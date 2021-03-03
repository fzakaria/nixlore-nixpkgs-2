From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fold -> foldr
Date: Wed, 03 Mar 2021 07:40:43 +0000
Message-ID: <110742.c789509645@nixpkgs.nixlore.dev>
In-Reply-To: <110742@nixpkgs.nixlore.dev>
References: <110742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110742#issuecomment-789509645
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running: `NIX_SHOW_STATS=1 time nix-instantiate nixos/release-combined.nix -A nixos.tests.misc.x86_64-linux --dry-run`

before
```
{
  "cpuTime": 4.4831,
  "envs": {
    "number": 8040823,
    "elements": 9909621,
    "bytes": 207930136
  },
  "list": {
    "elements": 5932327,
    "bytes": 47458616,
    "concats": 193616
  },
  "values": {
    "number": 12971839,
    "bytes": 311324136
  },
  "symbols": {
    "number": 118285,
    "bytes": 4366233
  },
  "sets": {
    "number": 1158225,
    "bytes": 305840304,
    "elements": 12357271
  },
  "sizes": {
    "Env": 16,
    "Value": 24,
    "Bindings": 8,
    "Attr": 24
  },
  "nrOpUpdates": 441021,
  "nrOpUpdateValuesCopied": 8904098,
  "nrThunks": 8005723,
  "nrAvoided": 10451397,
  "nrLookups": 3357854,
  "nrPrimOpCalls": 4350366,
  "nrFunctionCalls": 7254051,
  "gc": {
    "heapSize": 621469696,
    "totalBytes": 1090436352
  }
}
```
after
```
{
  "cpuTime": 4.45351,
  "envs": {
    "number": 8032348,
    "elements": 9892932,
    "bytes": 207661024
  },
  "list": {
    "elements": 5927432,
    "bytes": 47419456,
    "concats": 192848
  },
  "values": {
    "number": 12930424,
    "bytes": 310330176
  },
  "symbols": {
    "number": 118268,
    "bytes": 4429547
  },
  "sets": {
    "number": 1155028,
    "bytes": 300472592,
    "elements": 12134682
  },
  "sizes": {
    "Env": 16,
    "Value": 24,
    "Bindings": 8,
    "Attr": 24
  },
  "nrOpUpdates": 439018,
  "nrOpUpdateValuesCopied": 8709175,
  "nrThunks": 7971489,
  "nrAvoided": 10436936,
  "nrLookups": 3348099,
  "nrPrimOpCalls": 4344621,
  "nrFunctionCalls": 7246543,
  "gc": {
    "heapSize": 604692480,
    "totalBytes": 1083838032
  }
}
```
Most of the numbers improve <1%, and heapSize is reduced ~3%.
