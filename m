From: "abrenk" <abrenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes: certmgr.service fails on pre start because of legacy Common Name field
Date: Wed, 24 Mar 2021 18:32:51 +0000
Message-ID: <96083.c806061869@nixpkgs.nixlore.dev>
In-Reply-To: <96083@nixpkgs.nixlore.dev>
References: <96083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96083#issuecomment-806061869
X-GitHub-Login: abrenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got the `certmgr.service` to start using the following workaround:

```
rm /etc/systemd/system
mkdir /etc/systemd/system
cp -a /etc/static/systemd/system/* /etc/systemd/system
mkdir /etc/systemd/system/certmgr.service.d
printf "[Service]\\nEnvironment=\"GODEBUG=x509ignoreCN=0\"" > /etc/systemd/system/certmgr.service.d/override.conf
systemctl daemon-reload
systemctl restart certmgr.service
```

Of course you have to restore the original symlink at some point in the future:
```
rm -rf /etc/systemd/system
ln -s /etc/static/systemd/system /etc/systemd/system
```
