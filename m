From: "Kyle Wanzek" <kyle@bookbub.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] Try this patch
Date: Thu, 10 Sep 2020 14:14:15 +0000
Message-ID: <97663.patch.036099578c38@nixpkgs.nixlore.dev>
In-Reply-To: <97663@nixpkgs.nixlore.dev>
References: <97663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97663/commits/036099578c38d54eacb8c09691b5d26c100d73aa
X-GitHub-Login: kyle-bookbub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/cpython/3.5/no-ldconfig.patch      | 44 ++++++-------------
 1 file changed, 13 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/3.5/no-ldconfig.patch b/pkgs/development/interpreters/python/cpython/3.5/no-ldconfig.patch
index 9718b1d8dceb..fb2c7bd4a954 100644
--- a/pkgs/development/interpreters/python/cpython/3.5/no-ldconfig.patch
+++ b/pkgs/development/interpreters/python/cpython/3.5/no-ldconfig.patch
@@ -16,46 +16,28 @@ index 7684eab81d..e9957d7951 100644
      import re, tempfile
  
      def _findLib_gcc(name):
--        # Run GCC's linker with the -t (aka --trace) option and examine the
--        # library name it prints out. The GCC command will fail because we
--        # haven't supplied a proper program with main(), but that does not
--        # matter.
--        expr = os.fsencode(r'[^\(\)\s]*lib%s\.[^\(\)\s]*' % re.escape(name))
--
--        c_compiler = shutil.which('gcc')
--        if not c_compiler:
--            c_compiler = shutil.which('cc')
--        if not c_compiler:
--            # No C compiler available, give up
--            return None
--
--        temp = tempfile.NamedTemporaryFile()
+-        expr = r'[^\(\)\s]*lib%s\.[^\(\)\s]*' % re.escape(name)
+-        fdout, ccout = tempfile.mkstemp()
+-        os.close(fdout)
+-        cmd = 'if type gcc >/dev/null 2>&1; then CC=gcc; elif type cc >/dev/null 2>&1; then CC=cc;else exit 10; fi;' \
+-              'LANG=C LC_ALL=C $CC -Wl,-t -o ' + ccout + ' 2>&1 -l' + name
 -        try:
--            args = [c_compiler, '-Wl,-t', '-o', temp.name, '-l' + name]
--
--            env = dict(os.environ)
--            env['LC_ALL'] = 'C'
--            env['LANG'] = 'C'
+-            f = os.popen(cmd)
 -            try:
--                proc = subprocess.Popen(args,
--                                        stdout=subprocess.PIPE,
--                                        stderr=subprocess.STDOUT,
--                                        env=env)
--            except OSError:  # E.g. bad executable
--                return None
--            with proc:
--                trace = proc.stdout.read()
+-                trace = f.read()
+-            finally:
+-                rv = f.close()
 -        finally:
 -            try:
--                temp.close()
+-                os.unlink(ccout)
 -            except FileNotFoundError:
--                # Raised if the file was already removed, which is the normal
--                # behaviour of GCC if linking fails
 -                pass
+-        if rv == 10:
+-            raise OSError('gcc or cc command not found')
 -        res = re.search(expr, trace)
 -        if not res:
 -            return None
--        return os.fsdecode(res.group(0))
+-        return res.group(0)
 +        return None
  
  
