From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: 2.14.0 -> 2.14.1
Date: Fri, 29 Jan 2021 03:50:14 +0000
Message-ID: <110171.c769556356@nixpkgs.nixlore.dev>
In-Reply-To: <110171@nixpkgs.nixlore.dev>
References: <110171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110171#issuecomment-769556356
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Labeled as security due to two CVEs. Quoting the Arch security list:

- CVE-2015-8011 (arbitrary code execution)

  A buffer overflow in the lldp_decode function in
  daemon/protocols/lldp.c in lldpd before 0.8.0 allows remote attackers
  to cause a denial of service (daemon crash) and possibly execute
  arbitrary code via vectors involving large management addresses and TLV
  boundaries.

- CVE-2020-27827 (information disclosure)

  A security issue was found in lldpd before version 1.0.8. A packet that
  contains multiple instances of certain TLVs will cause lldpd to
  continually allocate memory and leak the old memory.  As an example,
  multiple instances of system name TLV will cause old values to be
  dropped by the decoding routine.
