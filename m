From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: autocommit updates
Date: Tue, 08 Aug 2023 22:26:28 +0000
Message-ID: <247240.rc1287752186@nixpkgs.nixlore.dev>
In-Reply-To: <247240.patch.a56241ed7b80@nixpkgs.nixlore.dev>
References: <247240@nixpkgs.nixlore.dev> <247240.patch.a56241ed7b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247240#discussion_r1287752186
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/plugins/update_plugins.py b/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
> @@ -380,6 +380,12 @@ def main():
>  
>      write_result(result)
>  
> +    # Commit the result
> +    commitMessage = "jetbrains.plugins: update"
> +    print("#### Committing changes... ####")
> +    run(['git', 'add', PLUGINS_FILE], check=True)
> +    run(['git', 'commit', '--file=-'], input=commitMessage.encode(), check=True)

```suggestion
    run(['git', 'commit', f'{PLUGINS_FILE}' f'-m {ommitMessage.encode()}'], check=True)
```
you could probably do this in one line. Also why are you adding the commitMessage with the `input` parameter like above instead of doing `-m`?
