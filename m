From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Sat, 08 Jul 2023 16:23:28 +0000
Message-ID: <241339.c1627393847@nixpkgs.nixlore.dev>
In-Reply-To: <241339@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#issuecomment-1627393847
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange I've removed the unnecessary extraFlags part of the wrapper, but the program still needs to be wrapped with nodejs in order for the daemon to be functional. That is why I've kept
```nix
postInstall = ''
   wrapProgram "$out/bin/prettierd" --prefix PATH : "${nodejs}/bin"
'';
  ```
  
Additionally, I am concerned about the maintenance of the package.json - does it mean that when we would like too update it (package.json), we need to get the package.json from source manually and then copy it to the nixpkgs directory?
