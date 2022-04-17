From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp can't find libhostfxr.so
Date: Sun, 17 Apr 2022 13:19:08 +0000
Message-ID: <166543.c1100873974@nixpkgs.nixlore.dev>
In-Reply-To: <166543@nixpkgs.nixlore.dev>
References: <166543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166543#issuecomment-1100873974
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Omnisharp has been updated to v1.38.2 (on master, at least), does this error still occur?

Still occurs for me. Now the error is that it cannot find System.Configuration.ConfigurationManager with version 4.0.3

It seems there is a mismatch, dotnet-sdk package contains System.Configuration.ConfigurationManager with version 4.0.0:

```
$ strings /nix/store/2r9ikyxvnbf76scc7ymcipwkijmmdbhd-dotnet-sdk-6.0.201/sdk/6.0.201/System.Configuration.ConfigurationManager.dll | grep System.Configuration,        
WSystem.Configuration, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a
```

The same error was reported in omnisharp repository - https://github.com/OmniSharp/omnisharp-roslyn/issues/2383
