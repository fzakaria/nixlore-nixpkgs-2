From: "baduhai" <baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optionally install training data with libpostal
Date: Tue, 04 Jul 2023 21:54:12 +0000
Message-ID: <240179.c1620781692@nixpkgs.nixlore.dev>
In-Reply-To: <240179@nixpkgs.nixlore.dev>
References: <240179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240179#issuecomment-1620781692
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should now be able to compile and run the example above. And the nix path-info checks out when the lib is built with data and without:

```console
 > nix path-info -Sh /nix/store/xc1755vlpwr2pa72y2565ma4x4a4nl41-libpostal-1.1
/nix/store/xc1755vlpwr2pa72y2565ma4x4a4nl41-libpostal-1.1         40.7M
 > nix path-info -Sh /nix/store/sqhmpjllh1ab0p5gzapr77mggbijs7zy-libpostal-1.1
/nix/store/sqhmpjllh1ab0p5gzapr77mggbijs7zy-libpostal-1.1          1.9G
```

The issue I'm facing now, is that even `withData = false`, nix builds `libpostal-data` even though it doesn't link it to libpostal. So the path-info doesn't increase in size, but the disk space is still used. Do you have a recommendation on how to fix that?
