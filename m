From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildNixShellImage static PATH is too restrictive
Date: Tue, 04 Mar 2025 04:22:36 +0000
Message-ID: <211454.c2696154068@nixpkgs.nixlore.dev>
In-Reply-To: <211454@nixpkgs.nixlore.dev>
References: <211454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211454#issuecomment-2696154068
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue for GitLab Runner's Docker executor where it will override the image's default command that starts the shell with the generated `nix-shell-rc` file.

For non-interactive non-login shells, the `nix-shell-rc` file probably needs to be linked to `/etc/bashrc` (since Nix's `bash` [sets `SYS_BASHRC` to `/etc/bashrc`](https://github.com/NixOS/nixpkgs/blob/ba487dbc9d04e0634c64e3b1f0d25839a0a68246/pkgs/shells/bash/5.nix#L47)) in the image so that `PATH` and other environment variables (e.g. those set by a shell hook) are properly set.

That way, all Bash shells regardless of interactivity or login should (?) have the Nix shell's variables set.

The one edge case might be subshells (e.g. `bash` within `bash`) but I'm not sure how important that is.

---

This won't fix the Jenkins issue though since it's skipping Bash completely. That will probably need the input shell's build inputs to be added to the image's `PATH` directly instead of relying on `nix-shell-rc` to be executed (though this may be needed for environment variables set by shell hooks).

Need to see if [`devShellTools`](https://nixos.org/manual/nixpkgs/stable#chap-devShellTools) can be used to extract the build inputs and add those to `staticPath`.
