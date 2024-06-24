From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 24 Jun 2024 20:46:15 +0000
Message-ID: <179136.c2187374166@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-2187374166
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an argument by analogy if a straight up simplification argument does not convince you.

Prior to .NET Core the .csproj files looked like this: https://gist.github.com/lostmsu/e0375a3bc9a6ff70bfc4269c254b7b65 (I'm not even gonna paste it here, cause it is so obnoxious).

Now they look like this:
```xml
<Project Sdk="Microsoft.NET.Sdk">

  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net7.0</TargetFramework>
  </PropertyGroup>

</Project>
```
The crucial difference between the two is that most people developing C# code do not and should not care about intricacies of MSBuild unless they really need it. Simple projects should be straightforward. And most projects should be simple. If you remember, `packages.config` was even a separate file!

> We need to know nix to work with it effectively

I was writing above before I saw your comment, and it still stands. No. You don't need to know Nix. Like you might not know ARM64 assembly to write Swift for iOS. And you don't need to know how _exactly_ a `HashSet` is implemented internally. There are abstraction layers and build tooling for .NET projects on Nix is one of them.
