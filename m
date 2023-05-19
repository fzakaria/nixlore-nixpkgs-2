From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sshd: check for duplicate config keys
Date: Fri, 19 May 2023 00:58:40 +0000
Message-ID: <231467.c1553862713@nixpkgs.nixlore.dev>
In-Reply-To: <231467@nixpkgs.nixlore.dev>
References: <231467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231467#issuecomment-1553862713
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR @nyanotech . This is a real concern. I believe an even better solution would be to standardize the case in the module system so it could detect setting duplication itself ? But it looks like a difficult change also release is closing in so your fix could at least provide some safeguard for the release.

A few things:
- the current error message could be improved to explain why it's a problem to have duplicated settings (aka ssh will ignore the subsequent ones
- it will complain even when the values are equal. This is less of an issue and we could keep the warning even there.
```
  PasswordAuthentication = true;
  passwordAuthentication = true;
```
triggers too
```
       … while calling the 'head' builtin

         at /nix/store/5hkp141clbdi6fg36wpb0y85rljlcypn-source/lib/attrsets.nix:780:11:

          779|         || pred here (elemAt values 1) (head values) then
          780|           head values
             |           ^
          781|         else

       … while evaluating the attribute 'value'

         at /nix/store/5hkp141clbdi6fg36wpb0y85rljlcypn-source/lib/modules.nix:759:9:

          758|     in warnDeprecation opt //
          759|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          760|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error:
       Failed assertions:
       - Duplicate sshd config key; does your capitalization match the option's?
       ```
