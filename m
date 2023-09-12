From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Tue, 12 Sep 2023 18:16:51 +0000
Message-ID: <254790.c1716207157@nixpkgs.nixlore.dev>
In-Reply-To: <254790@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#issuecomment-1716207157
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so with your idea, the implementation of simple-efi would look something like this I guess?
```
{
  disko.devices = {
    disk = {
      vdb = {
        device = "/dev/disk/by-id/some-disk-id";
        content.gpt = {
          partitions = {
            ESP = {
              type = "EF00";
              size = "100M";
              content.filesystem = {
                format = "vfat";
                mountpoint = "/boot";
              };
            };
            root = {
              size = "100%";
              content.filesystem = {
                format = "ext4";
                mountpoint = "/";
              };
            };
          };
        };
      };
    };
  };
}
```

So the current types would just be some options? I have to play around with that and see what problems I encounter when implementing it. although I think it could be a bit harder.

The hard part I'm not sure about is reusing of types. since something like the current `type = luks` can appear at many different points in the tree:

```
disko.devices.disk.main = {
  device = "/dev/sda";
  content.luks = {
    passwordFile = "/tmp/test1.pw";
      content.gpt = {
      partitions.main = {
        size = "100%";
        content.luks = {
          passwordFile = "/tmp/test.pw";
          content.mdadm = {
          };
        };
      };
    };
  }; 
};
```

SO how would I reuse the luks "type" here? currently it's a submodule but not sure if I can do this with the proposed type?
