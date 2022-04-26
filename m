From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nodejs inside docker image using dockerTools.buildImage cannot start in NixOS (but starts in Ubuntu)
Date: Tue, 26 Apr 2022 06:39:08 +0000
Message-ID: <170279.c1109406331@nixpkgs.nixlore.dev>
In-Reply-To: <170279@nixpkgs.nixlore.dev>
References: <170279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170279#issuecomment-1109406331
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some further testing.

I've built the same image using the above expression.

If I try to run it on NixOS docker, I get the above error.

If I put it into an Ubuntu 22.04 LTS virtual machine `Linux cmcdragonkai-VirtualBox 5.15.0-27-generic #28-Ubuntu SMP Thu Apr 14 04:55:28 UTC 2022 x86_64 x86_64 x86_64 GNU/Linux`, it ends up running fine.

![image](https://user-images.githubusercontent.com/640797/165237193-024ed454-8a05-4a7c-89b8-111c49313fa4.png)

I believe this is a NixOS problem. My docker configuration on NixOS is simple:

```
*     virtualisation.docker = {
        enable = true;
        enableNvidia = true;
        storageDriver = "zfs";
*       extraOptions = "--bip 172.18.0.1/16";
      };
```
