From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Fri, 04 Dec 2020 15:33:02 +0000
Message-ID: <95226.c738849002@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-738849002
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Progress! In a narrow sense of the word..
> 
> Adding `${args.rev}` helped. Now we're back to
> 
> ```
> error: --- Error --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
> builder for '/nix/store/h42zql6d38gwglnb8q0dabsp3ypxkl5p-gitLfsCheck.drv' failed with exit code 1
> ------------------------------------------------------------------------------------------------ show-trace ------------------------------------------------------------------------------------------------
> trace: while evaluating the attribute 'DISABLE_GIT_LFS_CHECK' of the derivation 'rust_veloren-common-0.8.0'
> ```

Can you try with the latest commit on branch `yusdacra/override-git-lfs`, and adding `disableGitLfsCheck = true;` to last `import "${velorenSrc}/nix" { ... }`? That should disable the git-lfs check. I want to see if the assets are *actually* in place since the git-lfs check fails. If the game builds and can't load one of the assets it'll panic and abort.
