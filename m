From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepspeech: init at 0.9.3
Date: Fri, 26 Mar 2021 15:02:35 +0000
Message-ID: <117416.rc602364898@nixpkgs.nixlore.dev>
In-Reply-To: <117416.patch.8af9c0c4206f@nixpkgs.nixlore.dev>
References: <117416@nixpkgs.nixlore.dev> <117416.patch.8af9c0c4206f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117416#discussion_r602364898
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/deepspeech/default.nix b/pkgs/misc/deepspeech/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    install -D libdeepspeech.so $out/lib/libdeepspeech.so
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://github.com/mozilla/DeepSpeech;
> +    description = "Open source embedded (offline, on-device) speech-to-text engine, which can run in real time on broad range of devices";
> +    license = licenses.mpl20;
> +    platforms = platforms.linux;

This only packages the x86_64-linux prebuilt version.
```suggestion
    platforms = [ "x86_64-linux" ];
```
