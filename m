From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Thu, 01 Oct 2020 19:43:52 +0000
Message-ID: <98915.c702357629@nixpkgs.nixlore.dev>
In-Reply-To: <98915@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#issuecomment-702357629
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking into it some more, this PR also helps solve #63043. Normally talloc uses `python-config`, but it will fall back to using the `sysconfig` module if `python-config` is not found ([apparently this is to support Windows](https://github.com/samba-team/samba/blob/0b742ec6a0558397d5cf01b99a401f8e2bc0e2e0/third_party/waf/waflib/Tools/python.py#L387), but it seems to work fine on Linux). You can force this to happen by setting `PYTHON_CONFIG=/invalid` in the environment. This also applies to samba and tdb, which all use the same build system.
