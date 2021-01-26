From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-lsp: 8.0.0 -> 9.0.0
Date: Tue, 26 Jan 2021 17:45:10 +0000
Message-ID: <110663.c767712105@nixpkgs.nixlore.dev>
In-Reply-To: <110663@nixpkgs.nixlore.dev>
References: <110663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110663#issuecomment-767712105
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change to `pkgs/tools/misc/kak-lsp/default.nix` looks good, thanks for the update.
> 
> You add the same file again at `pkgs/applications/editors/kakoune/plugins/kak-lsp.nix`, which is not necessary.
> You can add `kak-lsp` to `kakounePlugins` with `inherit kak-lsp;` in the beginning of `pkgs/applications/editors/kakoune/plugins/default.nix` (just add it to the list of `inherit parinfer-rust rep;` and to the package inputs in the first line).
> `inherit pkgname;` is equivalent to `pkgname = pkgname;`: It adds an attribute with the same name as a variable from the current scope.

Sorry, I missed the fact that I pushed my commit on the top of existing. Thanks for pointing out. Pushed again, and now there is only one commit containing both changes. Let me know if you like me to split into two commits in this same PR.
