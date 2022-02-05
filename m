From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formula: init at 2.0
Date: Sat, 05 Feb 2022 21:43:02 +0000
Message-ID: <157626.c1030703856@nixpkgs.nixlore.dev>
In-Reply-To: <157626@nixpkgs.nixlore.dev>
References: <157626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157626#issuecomment-1030703856
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones I tried to make a wrapper but didn't succeed:


```nix
  installPhase = ''
    runHook preInstall

    makeWrapper ${dotnet-sdk_5}/bin/dotnet $out/bin/formula \
      --add-flags "$out/bin/formula"

    runHook postInstall
  '';

```

I get the error 
```ShellSession
❯ ./result/bin/formula 
Could not execute because the specified command or file was not found.
Possible reasons for this include:
  * You misspelled a built-in dotnet command.
  * You intended to execute a .NET program, but dotnet-/nix/store/afsp5agxrcw5hjcpk15lwxcbchh8qbb7-formula-dotnet-2.0/bin/formula does not exist.
  * You intended to run a global tool, but a dotnet-prefixed executable with this name could not be found on the PATH.
```
