From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc: 0.4.0 -> 0.5.0
Date: Tue, 20 Jun 2023 17:28:41 +0000
Message-ID: <238773.c1599221344@nixpkgs.nixlore.dev>
In-Reply-To: <238773@nixpkgs.nixlore.dev>
References: <238773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238773#issuecomment-1599221344
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM; but you might want to add sehll completions for the other one supported:
> 
> ```
> ./result/bin/qc completion    
> 
> Generate the autocompletion script for qc for the specified shell.
> See each sub-command's help for details on how to use the generated script.
> 
> Usage:
>   qc completion [command]
> 
> Available Commands:
>   bash        generate the autocompletion script for bash
>   fish        generate the autocompletion script for fish
>   powershell  generate the autocompletion script for powershell
>   zsh         generate the autocompletion script for zsh
> ```

@Janik-Haag, thank you for your feedback!
Is that possible to feed the output of a command to `installShellCompletion` during `postInstall`?

Something like: `qc completion fish | installShellCompletion --cmd qc --fish -`?

And will it be a problem for users that already have done this in their user-config?
