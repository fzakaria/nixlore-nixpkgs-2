From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: n8n: fails to start on aarch64
Date: Mon, 27 Sep 2021 05:11:44 +0000
Message-ID: <119687.c927536790@nixpkgs.nixlore.dev>
In-Reply-To: <119687@nixpkgs.nixlore.dev>
References: <119687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119687#issuecomment-927536790
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pretty sure it's because of the:
```
MemoryDenyWriteExecute = "yes"
```

in systemd' service configuration. This is incompatible with nodejs afaik, because its JIT relies on the fact it can rewrite the program's code dynamically.
