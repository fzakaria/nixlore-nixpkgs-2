From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Thu, 27 May 2021 17:21:54 +0000
Message-ID: <121583.c849806161@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-849806161
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) As hash differs between extension registries. And some people might choose to use MS VSCode (it's possible, right?) and use MS registry or even a new different registry might come along (since open-vsx is not neutral, [forbids GPL](https://www.eclipse.org/legal/licenses.php#nonapproved), requires GitHub etc.).
1.1) Shouldn't extension hash be kept for each extension registry?
1.2) Can [VSCode package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscode.nix) still legally use Microsoft Marketplace?

---

2) On my last review attempt I stopped on an issue on my host (unrelated to this PR), when listing extensions using codium it would error: `codium --list-extensions`
```
Error: Trying to add a disposable to a DisposableStore that has already been disposed of. The added object will be leaked!
    at u.add (/nix/store/88jzhxkcdry21snb7x22zlk8xxl0kj46-vscodium-1.56.2/lib/vscode/resources/app/out/vs/code/node/cli.js:6:4076)
    at f._register (/nix/store/88jzhxkcdry21snb7x22zlk8xxl0kj46-vscodium-1.56.2/lib/vscode/resources/app/out/vs/code/node/cli.js:6:4479)
    at f.startWatching (/nix/store/88jzhxkcdry21snb7x22zlk8xxl0kj46-vscodium-1.56.2/lib/vscode/resources/app/out/vs/code/node/cliProcessMain.js:11:5879)
    at processTicksAndRejections (internal/process/task_queues.js:93:5)
```
Seen this? Any suggestion?
