From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes etcd does not start correctly
Date: Sun, 23 May 2021 10:18:33 +0000
Message-ID: <124037.c846538656@nixpkgs.nixlore.dev>
In-Reply-To: <124037@nixpkgs.nixlore.dev>
References: <124037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124037#issuecomment-846538656
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this hack to work around this:
```
systemd.services.etcd.preStart = ''${pkgs.writeShellScript "etcd-wait" ''
  while [ ! -f /var/lib/kubernetes/secrets/etcd.pem ]; do sleep 1; done
''}'';
```
