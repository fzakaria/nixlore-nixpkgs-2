From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python unstable 2021-11-25
Date: Mon, 20 Dec 2021 18:08:02 +0000
Message-ID: <147426.c998156050@nixpkgs.nixlore.dev>
In-Reply-To: <147426@nixpkgs.nixlore.dev>
References: <147426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147426#issuecomment-998156050
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`staging` and `staging-next` fail to build `bpython`:

```
$ nix build -f. python3Packages.bpython -L
...
python3.9-bpython> unpacking source archive /nix/store/9d0qp9mpxsvlxs9wkqvmbsyb02vpx7ff-bpython-0.22.1.tar.gz
python3.9-bpython> source root is bpython-0.22.1
python3.9-bpython> setting SOURCE_DATE_EPOCH to timestamp 1636367222 of file bpython-0.22.1/setup.cfg
python3.9-bpython> patching sources
python3.9-bpython> applying patch /nix/store/vz4q2sd2g43ham91p2f5sal27yikks7v-clipboard-make-which-substitutable.patch
python3.9-bpython> can't find file to patch at input line 16
python3.9-bpython> Perhaps you used the wrong -p or --strip option?
```

Bisect landed on  c064af6e4a3786baa4ce1d294734cd23a90eceb0 `python3Packages.bpython: 0.21 -> 0.22.1`.
