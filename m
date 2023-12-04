From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kaleido
Date: Mon, 04 Dec 2023 22:57:37 +0000
Message-ID: <195960.c1839675888@nixpkgs.nixlore.dev>
In-Reply-To: <195960@nixpkgs.nixlore.dev>
References: <195960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195960#issuecomment-1839675888
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone needs to use kaleido now, the binary can be patched with patchelf (set interpreter and rpaths).

I also had to change the following line in `kaleido/scopes/base.py`:
```python
proc_args = self._build_proc_args()
```
to
```python
proc_args = ["sh"] + self._build_proc_args()
```
