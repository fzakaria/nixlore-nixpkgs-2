From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Fri, 19 Feb 2021 17:11:16 +0000
Message-ID: <104712.c782210946@nixpkgs.nixlore.dev>
In-Reply-To: <104712@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#issuecomment-782210946
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 , I am having a hard time not using `pkgs`:
For example, if I replace the occurrences of `pkgs.wfuzz` in `wfuzz.nix`, the I get the following:
```bash
nix-shell -p 'security-wordlists.withLists(l: with l; [ wfuzz ])'
error: --- EvalError ----------------------------------------------------------------------------------------------- nix-shell
at: (11:3) in file: /home/pamplemousse/Workspace/tools/nixpkgs/pkgs/tools/security/wordlists/wfuzz.nix

    10|   pname = "wfuzz";
    11|   version = wfuzz.version;
      |   ^
    12| 

infinite recursion encountered
```
