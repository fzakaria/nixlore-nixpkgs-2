From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `machinectl pull-tar` doesn't work anymore
Date: Fri, 19 Nov 2021 14:38:46 +0000
Message-ID: <108158.c974127299@nixpkgs.nixlore.dev>
In-Reply-To: <108158@nixpkgs.nixlore.dev>
References: <108158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108158#issuecomment-974127299
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After writing this comment i searched systemd issues and found this https://github.com/systemd/systemd/issues/21397 which matches the current issue. not sure about the issue reported in this issue though


~~ ignore
Now it fails with
```
Failed to rename to final image name to /var/lib/machines/.tar-https:\x2f\x2fnspawn\x2eorg\x2fstorage\x2fubuntu\x2fbionic\x2ftar\x2fimage\x2etar\x2exz.\x221408658-5d118bf3c7776\x22: Operation not permitted
```

some relevant sections

https://github.com/systemd/systemd/blob/14efbfd96d67800e55137f89ec7a09d81049d176/src/import/pull-tar.c#L507

https://github.com/systemd/systemd/blob/14efbfd96d67800e55137f89ec7a09d81049d176/src/basic/tmpfile-util.c#L171 

```
sudo tree -a /var/lib/machines -L 6
/var/lib/machines
└── .#
    └── nix
        └── store
            └── nwg8in201f7y6vdm787v3j84jjrn0ayw-gnutar-1.34
                └── bin
                    ├── tar3c6aa310bf327def
                    ├── tar80aa3b07a301ea7d
                    ├── tar90f1cd9bf4e97f5d
                    ├── tar93245c3df854b83d
                    ├── tarb7cad9f91851bff4
                    └── tard8cfa9405bc42866
```
~~
