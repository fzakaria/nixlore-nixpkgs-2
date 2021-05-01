From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amazon-init fails due to OOM - t3a.nano ec2 instance with 512 MB RAM
Date: Sat, 01 May 2021 09:14:05 +0000
Message-ID: <119760.c830592768@nixpkgs.nixlore.dev>
In-Reply-To: <119760@nixpkgs.nixlore.dev>
References: <119760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119760#issuecomment-830592768
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would vote for the more generic solution (supporting a shell script). It happens to also solve my problem, where I use nixos configuration sources from S3. Here's the the user-data I use and would like support for:
```
#!/usr/bin/bash

# prepare swap
fallocate -l 1G /swapfile
chmod 600 /swapfile
mkswap /swapfile
swapon /swapfile

# apply nixos configuration sourced from S3
outDir=/var/lib/nixos-config/
mkdir -p $outDir
aws s3 cp s3://${aws_s3_bucket_object.nixos-config-src.bucket}/${aws_s3_bucket_object.nixos-config-src.key} - | tar -C $outDir -xzf -
NIX_PATH=nixos-config=$outDir nixos-rebuild switch
```
