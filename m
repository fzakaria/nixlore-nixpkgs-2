From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knightos-scas: 0.4.6 -> 0.5.3, knightos-z80e: 0.5.0 -> 0.5.2
Date: Wed, 25 Nov 2020 11:26:33 +0000
Message-ID: <99272.c733649113@nixpkgs.nixlore.dev>
In-Reply-To: <99272@nixpkgs.nixlore.dev>
References: <99272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99272#issuecomment-733649113
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of git bisect
```
git bisect start 'master' '0.4.6'
9cb7459 bad Update license
b6c5548 good Switch _XOPEN_SOURCE to 700. You win, skarnet.

git bisect good 0c006b785de49d0a850b34bbe230ecd8d99a92cf
0c006b7 good List: don't memmove when deleting the last entry

git bisect bad 5d063e608a4747fce74a64c159562712b97f2458
5d063e6 bad Cleanup file reading

git bisect bad fc4b644c3c7748c4226760a34d0aed8a9a6be9ac
fc4b644 bad Make it possible to exclude libscas from build

git bisect good 245348b63c3984dbf16413405e28af30bdcd3541
245348b good Fix last kernel memory leak

git bisect good 229d08addf4a75101e4005cf503b4b7f6c5ad735
229d08a good Update status

fc4b644c3c7748c4226760a34d0aed8a9a6be9ac is the first bad commit
```
