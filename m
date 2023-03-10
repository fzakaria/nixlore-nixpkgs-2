From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] CLOSED shavee: init at 0.5.1
Date: Fri, 10 Mar 2023 18:58:17 +0000
Message-ID: <220515.rc1132769343@nixpkgs.nixlore.dev>
In-Reply-To: <220515.rc1132704624@nixpkgs.nixlore.dev>
References: <220515@nixpkgs.nixlore.dev> <220515.rc1132704624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220515#discussion_r1132769343
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/shavee/default.nix b/pkgs/applications/misc/shavee/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      libiconv
> +      linux-pam
> +      openssl
> +      openssl.dev
> +
> +  ];
> +
> +  buildPhase = ''

aah, I see. I introduced `buildPhase` when the target name was different than expected but based on your recommendations this is no longer necessary. 

```
 # these tests require network access
  checkFlags = [
    "--skip=filehash::tests::remote_file_hash"
    "--skip=filehash::tests::get_filehash_unit_test"
  ];
```
Thanks for this. It's good to know there was a better way of skipping these particular tests.
