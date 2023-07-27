From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: init at 0.14.91
Date: Thu, 27 Jul 2023 00:44:23 +0000
Message-ID: <245149.rc1275613952@nixpkgs.nixlore.dev>
In-Reply-To: <245149.patch.36034191ac13@nixpkgs.nixlore.dev>
References: <245149@nixpkgs.nixlore.dev> <245149.patch.36034191ac13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245149#discussion_r1275613952
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/planner/default.nix b/pkgs/applications/office/planner/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = version;
> +    hash = "sha256:1xmariry1dwpg5sv8938wskzxvqknifsl1wfsi4qjan2zxk2s5rg";
> +  };
> +
> +  postPatch = ''patchShebangs \
> +                  meson_post_install.sh \
> +                  tools/strip_trailing_white_space.sh \
> +                  tests/python/task-test.py'';  # grep '^#! */' -R .

```suggestion
  postPatch = ''
    patchShebangs\
      meson_post_install.sh \
      tools/strip_trailing_white_space.sh \
      tests/python/task-test.py
  '';
```
