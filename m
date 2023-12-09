From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd journal remote and related
Date: Sat, 09 Dec 2023 00:53:19 +0000
Message-ID: <189277.c1848020818@nixpkgs.nixlore.dev>
In-Reply-To: <189277@nixpkgs.nixlore.dev>
References: <189277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189277#issuecomment-1848020818
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also not sure if gnutls is still required for more recent versions of systemd, can you check if it's still needed?

Yes it does, gateway test will fail otherwise with:
```
client # [    8.166503] systemd-journal-gatewayd[1017]: /run/secrets/client/key.pem has 0644 mode that is too permissive, please adjust the ownership and access mode.
client # [    8.167762] systemd-journal-gatewayd[1017]: Option --trust= is not available.
client # [    8.171842] systemd[1]: systemd-journal-gatewayd.service: Main process exited, code=exited, status=1/FAILURE
client # [    8.172825] systemd[1]: systemd-journal-gatewayd.service: Failed with result 'exit-code'.
client # [    8.181715] systemd[1]: Started Journal Gateway Service.
client # [    8.222356] systemd-journal-gatewayd[1021]: /run/secrets/client/key.pem has 0644 mode that is too permissive, please adjust the ownership and access mode.
```
