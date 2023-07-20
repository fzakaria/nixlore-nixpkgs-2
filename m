From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox gets wrong timezone on NixOS
Date: Thu, 20 Jul 2023 21:21:33 +0000
Message-ID: <238025.c1644624781@nixpkgs.nixlore.dev>
In-Reply-To: <238025@nixpkgs.nixlore.dev>
References: <238025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238025#issuecomment-1644624781
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it is a sandbox issue, would not using `security.sandbox.content.read_path_whitelist` in `about:config` be a workaround to this? I cannot reproduce the issue for some reason to test.

for `read_path_whitelist` ? can we set it programmatically ?

as for reproducing the issue, I have `nixos-rebuild build-vm --flake github:kirillrdy/dotfiles/firefox#tsutenkaku` that you can try if you wish

setting `MOZ_DISABLE_CONTENT_SANDBOX=1` fixes the issue, hence why I am confident its sandbox related

but whats strange is 

1) there are a few people that can not reproduce the issue
2) when i run with MOZ_SANDBOX_LOGGING=1
I get 
```
Sandbox: Recording mapping /nix/store/lyw3dwzv3wpvklmm5ky3zw3zxvx3nmvs-tzdata-2023c/share/zoneinfo/Australia/Melbourne -> /etc/localtime
Sandbox: Recording mapping /etc/zoneinfo/Australia/Melbourne -> /etc/localtime
Sandbox: Recording mapping /nix/store/lyw3dwzv3wpvklmm5ky3zw3zxvx3nmvs-tzdata-2023c/share/zoneinfo/Australia/Melbourne -> /etc/localtime
```

so maybe some sort of (reliable :rofl: ) race condition, hopefully upstream can shine some light on the issue
