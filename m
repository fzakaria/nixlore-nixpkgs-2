From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uim: 1.8.8 -> 1.8.9.b.20210104
Date: Thu, 28 Oct 2021 15:48:19 +0000
Message-ID: <143408.rc738527983@nixpkgs.nixlore.dev>
In-Reply-To: <143408.patch.fa7d407cac9c@nixpkgs.nixlore.dev>
References: <143408@nixpkgs.nixlore.dev> <143408.patch.fa7d407cac9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143408#discussion_r738527983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
> @@ -38,15 +38,15 @@ assert withFFI -> libffi != null;
>  assert withMisc -> libeb != null;

Those asserts are not really required and should be removed with the ``? null`` in the inputs. The reason is that they hide missing packages and eval errors. If the options are disabled nix does not build or evaluates the package beyond that a top-level entry exists.
