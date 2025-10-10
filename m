From: "gtebbutt" <gtebbutt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: needs a ksmbd module
Date: Fri, 10 Oct 2025 09:21:18 +0000
Message-ID: <141226.c3389037644@nixpkgs.nixlore.dev>
In-Reply-To: <141226@nixpkgs.nixlore.dev>
References: <141226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141226#issuecomment-3389037644
X-GitHub-Login: gtebbutt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need RDMA support with `ksmbd` for SMB Direct, you'll also want to add this extra kernel config:

```nix
  boot.kernelPatches = [ 
    {
      name = "smb-direct";
      patch = null;
      structuredExtraConfig = {
        CIFS_SMB_DIRECT = lib.kernel.yes;
        SMB_SERVER_SMBDIRECT = lib.kernel.yes;
      };
    }
  ];
```

And you probably *don't* want to enable any of the `networking.rxe` settings, which are for software RoCEv2 - if you've read far enough to care about this, you probably have a NIC that handles it in the driver and firmware already, and enabling the software version just confuses things. May be worth updating the docs for that setting to clarify that it's enabling one specific software implementation, rather than enabling a required kernel parameter for RDMA/RoCEv2 support more generally on the system, actually. 

Finally, if you're planning to use `ksmbd` for RDMA sharing to linux clients, or you're trying to use a linux machine to test your new `ksmbd` config... don't. In theory it should work as long as `CIFS_SMB_DIRECT` is enabled on the client, but the maintainer of the kernel module seems to have suggested that it's fundamentally broken on 6.x kernels: https://github.com/namjaejeon/ksmbd/issues/499#issuecomment-2585256794 and https://github.com/namjaejeon/ksmbd/issues/499#issuecomment-2585286084

If you're in a mixed-OS environment and need RDMA, just use NFS for the linux side. It's straightforward to enable it in the NFS server settings as long as `rdma-core` has been added to `environment.systemPackages`, and the instructions at https://www.kernel.org/doc/html/latest/admin-guide/nfs/nfs-rdma.html give some surprisingly useful pointers given that they're almost two decades old and marked as obsolete.
