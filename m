From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages3.gdtoolkit: fixup loose lark dependency
Date: Tue, 14 Feb 2023 10:43:30 +0000
Message-ID: <216280.c1429509895@nixpkgs.nixlore.dev>
In-Reply-To: <216280@nixpkgs.nixlore.dev>
References: <216280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216280#issuecomment-1429509895
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, found the issue - `gdtoolkit` tries to write files in a cache directory:
* The cache file path: https://github.com/Scony/godot-gdscript-toolkit/blob/8251fa142ea86b63263b6e7f84af21875668340c/gdtoolkit/parser/parser.py#L83-L85
* ...which is based on the cache directory: https://github.com/Scony/godot-gdscript-toolkit/blob/8251fa142ea86b63263b6e7f84af21875668340c/gdtoolkit/parser/parser.py#L52 and https://github.com/Scony/godot-gdscript-toolkit/blob/8251fa142ea86b63263b6e7f84af21875668340c/gdtoolkit/parser/parser.py#L153-L162
* Saving the parse result: https://github.com/Scony/godot-gdscript-toolkit/blob/8251fa142ea86b63263b6e7f84af21875668340c/gdtoolkit/parser/parser.py#L104

Looking at the docs of [os.path.expanduser](https://docs.python.org/3/library/os.path.html#os.path.expanduser), it should be possible to override `HOME` for the tests (e.g. by setting it to `$TMP`) so that the tests run in the sandbox
