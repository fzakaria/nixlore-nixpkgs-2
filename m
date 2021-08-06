From: "Simon-Laux" <Simon-Laux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deltachat-desktop: init at unstable-2021-08-04
Date: Fri, 06 Aug 2021 22:19:49 +0000
Message-ID: <130561.c894546478@nixpkgs.nixlore.dev>
In-Reply-To: <130561@nixpkgs.nixlore.dev>
References: <130561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130561#issuecomment-894546478
X-GitHub-Login: Simon-Laux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test results on macOS:
`nix-build -A python3.pkgs.deltachat` - works
`nix-build -A deltachat-desktop && ./result/bin/deltachat` - still broken, this time sth. different:
```
[6776:0807/003930.966525:FATAL:gpu_data_manager_impl_private.cc(415)] GPU process isn't usable. Goodbye.
```
`nix-build -A kdeltachat && ./result/bin/kdeltachat` - kirigami2-5.84.0 seems unavailable on macOS:
```
error: Package ‘kirigami2-5.84.0’ in /Users/user/nixpkgs/pkgs/development/libraries/kde-frameworks/default.nix:94 is marked as broken, refusing to evaluate.
```
