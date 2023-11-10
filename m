From: "joranvar" <joranvar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evil-WinRM OpenSSL: initialization error
Date: Fri, 10 Nov 2023 06:11:33 +0000
Message-ID: <255276.c1805157848@nixpkgs.nixlore.dev>
In-Reply-To: <255276@nixpkgs.nixlore.dev>
References: <255276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255276#issuecomment-1805157848
X-GitHub-Login: joranvar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be of interest: I get a similar error when using bolt to connect to a server (that gives the same error when using evil-winrm):

```
$ nix run nixpkgs#puppet-bolt -- command run 'pwd' --targets winrm://10.10.9.89 --user Administrator --password-prompt --no-ssl
Please enter your password:
Started on winrm://10.10.9.89...
Failed on winrm://10.10.9.89:
  Failed to connect to http://10.10.9.89:5985/wsman: Digest initialization failed: initialization error
Failed on 1 target: winrm://10.10.9.89
Ran on 1 target in 0.14 sec
```

```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.0, NixOS, 23.05 (Stoat), 23.05.20231101.34bdaaf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
