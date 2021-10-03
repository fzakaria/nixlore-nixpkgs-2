From: "mkroehnert" <mkroehnert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Sun, 03 Oct 2021 06:51:29 +0000
Message-ID: <95226.c932875499@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-932875499
X-GitHub-Login: mkroehnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yusdacra thank you very much for providing Airshipper with PR #137315.

It worked yesterday but stopped working today with the error message when trying to update to the latest binaries
```
[WARN] Unable to open libEGL.so: Library(DlOpen { desc: "libEGL.so: cannot open shared object file: No such file or directory" })
[INFO] Private capabilities: PrivateCapabilities { flip_y_requires_shift: true, imageless_framebuffers: true, image_view_usage: true, timeline_semaphores: true, texture_d24: true, texture_d24_s8: true, non_coherent_map_mask: 63 }
[INFO] Unzipping to "/home/<username>/.local/share/airshipper/profiles/default"
[ERROR] Error while performing filesystem operations. => Read-only file system (os error 30)
[ERROR] Installation failed with: Error while performing filesystem operations.
```
The directory itself is not read-only, but some links inside point to nix-store which is read only
```
drwxr-xr-x 10 <username> users      4096  3. Okt 08:38 assets
drwxr-xr-x  4 <username> users      4096  2. Okt 19:41 userdata
-rw-r--r--  1 <username> users 196031486  3. Okt 08:38 veloren
lrwxrwxrwx  1 <username> users        76  2. Okt 19:30 veloren-server-cli -> /nix/store/y6qvkg3fx2ljzbsp5p2bnnxl9n68ah8s-veloren-patch/veloren-server-cli
lrwxrwxrwx  1 <username> users        73  2. Okt 19:30 veloren-voxygen -> /nix/store/y6qvkg3fx2ljzbsp5p2bnnxl9n68ah8s-veloren-patch/veloren-voxygen
```
Please let me know, if this should be created as a separate issue.
