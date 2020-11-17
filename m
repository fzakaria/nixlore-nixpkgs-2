From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] kdeApplications: Use latest qt515 by default
Date: Tue, 17 Nov 2020 18:52:03 +0000
Message-ID: <102347.c729130618@nixpkgs.nixlore.dev>
In-Reply-To: <102347@nixpkgs.nixlore.dev>
References: <102347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102347#issuecomment-729130618
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar @FRidh

This MR somehow pulled in a change to `aliases.nix` from commit 0f1be681168c4cc8609ce1fd31cbad6639056aa5 without any of the other changes.  The result is that `ant-dracula-theme` is now broken on 20.09:
```
$ nix-build -A ant-dracula-theme '<nixpkgs>'
error: Alias ant-dracula-theme is still in all-packages.nix
```
The `aliases.nix` file states we should use `dracula-theme` instead of `ant-dracula-theme` yet that package doesn't exist in 20.09.  I think we need to either fix `aliases.nix` or backport #99704.
