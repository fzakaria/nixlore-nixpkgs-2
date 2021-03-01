From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-exts/ms-dotnettools-csharp: Init at 1.23.2
Date: Mon, 01 Mar 2021 04:13:37 +0000
Message-ID: <100181.c787622788@nixpkgs.nixlore.dev>
In-Reply-To: <100181@nixpkgs.nixlore.dev>
References: <100181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100181#issuecomment-787622788
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO we need some utility functions to automate some of this across a few packages.

Inside the vsix there is a package.json with a runtimeDependencies key with platform specific runtime dependencies. That is how VSCode finds and downloads runtime dependencies, in this case, OmniSharp, .NET Debugger, and Razor.

An idiomatic solution would be something that lets us do the following:

```
{vscode-utils, omnisharp, dotnet-debugger, razor-language-server}:
vscode-utils.buildVscodeMarketplaceExtension {
  mktplcRef = {
    name = "csharp";
    publisher = "ms-dotnettools";
    version = "1.23.2";
    sha256 = "0ydaiy8jfd1bj50bqiaz5wbl7r6qwmbz9b29bydimq0rdjgapaar";
  };
  runtimeDependencies = {
    "Omnisharp" = omnisharp;
    "Debugger" = dotnet-debugger;
    "Razor" = razor-language-server;
  }
}
```

...and buildVscodeMarketplaceExtension just does the magic of mapping the dependencies in package.json to the supplied runtimeDependencies,
