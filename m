From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlTestHook: run postgresqlTestSetupPost hook after setting up
Date: Wed, 25 Jan 2023 09:24:29 +0000
Message-ID: <212555.rc1086388690@nixpkgs.nixlore.dev>
In-Reply-To: <212555.patch.0ea2d480e412@nixpkgs.nixlore.dev>
References: <212555@nixpkgs.nixlore.dev> <212555.patch.0ea2d480e412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212555#discussion_r1086388690
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/postgresql-test-hook/postgresql-test-hook.sh b/pkgs/build-support/setup-hooks/postgresql-test-hook/postgresql-test-hook.sh
> @@ -71,6 +71,10 @@ EOF
>    header 'setting up postgresql'
>    eval "$postgresqlTestSetupCommands"
>  
> +  if [[ "${postgresqlTestPostSetupCommands:-}" != "" ]]; then
> +      eval "$postgresqlTestPostSetupCommands"
> +  fi

How about a hook?'

```suggestion
  runHook postgresqlTestSetupPost
```

This would just happen to be consistent with #175605
