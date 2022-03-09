From: "asmundo" <asmundo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: sort output not the input
Date: Wed, 09 Mar 2022 15:22:45 +0000
Message-ID: <162187.c1063035139@nixpkgs.nixlore.dev>
In-Reply-To: <162187@nixpkgs.nixlore.dev>
References: <162187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162187#issuecomment-1063035139
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am dyslexic and it could be that below commit message would be better: 

```
nuget-to-nix: deterministic sorting of output list

It is the package list output that should be sorted. The current output
sequence is not logical because '.' is sorted in front of '/' with
input sorting and is not deterministic for different language 
environments. 

To get a deterministic and logical sorting in environments with
different language configured, env "LC_ALL=C" is set and the produced
strings is that is sorted. To get alphabetic sorting and not a pure ASCII
value sort "--ignore-case" is added.
```
