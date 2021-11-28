From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Sun, 28 Nov 2021 17:08:50 +0000
Message-ID: <147690.rc757925141@nixpkgs.nixlore.dev>
In-Reply-To: <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev> <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#discussion_r757925141
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -322,6 +322,71 @@ rec {
> [...]
> +   *   files = [ drv1 "${drv2}/path/to/file" ];
> +   * }
> +   * # See also the `concatdText` helper function below.
> +   *
> +   * # Writes executable my-file to /nix/store/<store path>/bin/my-file
> +   * concatTextFile {
> +   *   name = "my-file";
> +   *   files = ''

this example does not work:
```
nix-repl> :b concatTextFile {                                         
                      name = "my-file";
                      files = ''
                        Contents of File
                      '';
                      executable = true;
                      destination = "/bin/my-file";
                    }   
my-file> cat: Contents: No such file or directory
my-file> cat: of: No such file or directory
my-file> cat: File: No such file or directory
error: builder for '/nix/store/8gz8nnn2qs4w89jn4w7795mm4rpfjwnp-my-file.drv' failed with exit code 1;
       last 3 log lines:
       > cat: Contents: No such file or directory
       > cat: of: No such file or directory
       > cat: File: No such file or directory
```
