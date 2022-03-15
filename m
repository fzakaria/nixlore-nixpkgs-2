From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Tue, 15 Mar 2022 23:03:05 +0000
Message-ID: <141583.c1068546701@nixpkgs.nixlore.dev>
In-Reply-To: <141583@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#issuecomment-1068546701
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is now a problem with how the module writes the configuration file: It only adds modified values to the file (excludes defaults).
> 
> Does that mean the modules file has to be rewritten with each value as it's own mkOption? Like so:
> 
> ```
> settings.cycle = mkOption {
>   type = ...;
>   default = ...;
>   description = ...;
> };
> ```

I think we just need to add 
`apply = recursiveUpdate default;`
