From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode cannot open zsh integrated terminal
Date: Mon, 22 Aug 2022 01:45:26 +0000
Message-ID: <181610.c1221695162@nixpkgs.nixlore.dev>
In-Reply-To: <181610@nixpkgs.nixlore.dev>
References: <181610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181610#issuecomment-1221695162
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VS Code copies the files from the Nix Store which leads to them having no write permissions which means that every time you open a zsh shell it fails by trying to overwrite the existing ones.

https://github.com/microsoft/vscode/blob/1.70.2/src/vs/platform/terminal/node/terminalEnvironment.ts#L192-L195

A fix should be released with the next version of VS Code:

https://github.com/microsoft/vscode/commit/342649329315974bc36d084310ae180f55106505
