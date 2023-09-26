From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gpu-screen-recorder_1.0.0_(2022-03-23)_?= =?utf-8?q?=E2=86=92_2023-08-15?=
Date: Tue, 26 Sep 2023 19:33:08 +0000
Message-ID: <249654.c1736168233@nixpkgs.nixlore.dev>
In-Reply-To: <249654@nixpkgs.nixlore.dev>
References: <249654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249654#issuecomment-1736168233
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for that, @sersorrel! I've been playing around with it and I'm still undecided on how to go about this. Here are the comparisons

``` nix
  postInstall = ''
    install -Dt $out/bin gpu-screen-recorder gsr-kms-server
    wrapProgram $out/bin/gpu-screen-recorder \
    --prefix LD_LIBRARY_PATH : ${libglvnd}/lib \
    --prefix PATH : $out/bin
  '';
```
As described above, this works fine, but the user would need to know the actual process will be called '.gpu-screen-recorder' and will need to adjust accordingly. 

``` nix
  postInstall = ''
    install -Dt $out/bin gpu-screen-recorder gsr-kms-server
    makeWrapper "$out/bin/gpu-screen-recorder" "$out/bin/gpu-screen-recorder-wrapped" \
    --prefix LD_LIBRARY_PATH : ${libglvnd}/lib \
    --prefix PATH : $out/bin
  '';
```
This method keeps the original binary named gpu-screen-recorder, but the user will need to run the wrapped binary for it to work, otherwise the PATHs don't get read:
```
Info: audio codec is forcefully set to aac at the moment because of issues with opus/flac. This is a temporary issue
gsr error: gsr_egl_load: failed to load libEGL.so.1, error: libEGL.so.1: cannot open shared object file: No such file or directory
gsr error: failed to load opengl
```

``` nix
  postInstall = ''
    install -Dt $out/bin gpu-screen-recorder gsr-kms-server
    mv $out/bin/gpu-screen-recorder $out/bin/.gpu-screen-recorder
    makeWrapper "$out/bin/.gpu-screen-recorder" "$out/bin/gpu-screen-recorder" \
    --prefix LD_LIBRARY_PATH : ${libglvnd}/lib \
    --prefix PATH : $out/bin
  '';
```
And finally this which is basically just the wrapProgram method again, just renamed.

Currently leaning towards the second one as nothing upstream would need to be changed aside from a small note that Nix users would need to run `gpu-screen-recorder-wrapped`

Haven't really looked into the module quite yet, but I don't think it'd be too difficult to get working as expected.

Greatly appreciate any feedback!
