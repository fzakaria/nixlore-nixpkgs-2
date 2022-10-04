From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 04 Oct 2022 15:30:06 +0000
Message-ID: <194310.c1267186351@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1267186351
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oops I think I forgot a flag. Can you try it again with the changes I just force-pushed?

It still wasn't working for me, but with
```diff
diff --git a/pkgs/tools/networking/curl-impersonate/update.py b/pkgs/tools/networking/curl-impersonate/update.py
index 34fc3e91f34..09e777f812f 100755
--- a/pkgs/tools/networking/curl-impersonate/update.py
+++ b/pkgs/tools/networking/curl-impersonate/update.py
@@ -35,9 +35,12 @@ def findpath(attr):
     path = json.loads(subprocess.run(
         ['nix', '--extra-experimental-features', 'nix-command flakes', 'eval', '--json', f'.#{attr}.meta.position'],
         capture_output=True, check=True).stdout).split(':', 1)[0]
-    outpath = json.loads(subprocess.run(
+    out = subprocess.run(
         ['nix', '--extra-experimental-features', 'nix-command flakes', 'eval', '--json', '--impure', '--expr', 'builtins.fetchGit ./.'],
-        capture_output=True).stdout)
+        capture_output=True)
+    print(f"stdout is: {out.stdout}")
+    print(f"stderr is: {out.stderr}")
+    outpath = json.loads(out.stdout)
     if outpath:
         path = path.replace(outpath, os.getcwd())

```
I saw
```
  0 at@dev:/home/at/code/system/nixpkgs/pkgs/tools/networking/curl-impersonate# ./update.py
stdout is: b''
stderr is: b"fatal: '/home/at/code/system/nixpkgs/pkgs/tools/networking/curl-impersonate' does not appear to be a git repository\nfatal: Could not read from remote repository.ou have the correct access rights\nand the repository exists.\nwarning: could not read HEAD ref from repo at 'file:///home/at/code/system/nixpkgs/pkgs/tools/networking/curl-imter'\nfatal: '/home/at/code/system/nixpkgs/pkgs/tools/networking/curl-impersonate' does not appear to be a git repository\nfatal: Could not read from remote repository.\n\nPle the correct access rights\nand the repository exists.\nerror: program 'git' failed with exit code 128\n(use '--show-trace' to show detailed location information)\n"
Traceback (most recent call last):
  File "/home/at/code/system/nixpkgs/pkgs/tools/networking/curl-impersonate/./update.py", line 89, in <module>
    pkgpath = findpath(attr)
  File "/home/at/code/system/nixpkgs/pkgs/tools/networking/curl-impersonate/./update.py", line 43, in findpath
    outpath = json.loads(out.stdout)
  File "/nix/store/ay0kw1fy63pwa8n06wvm89d4p30jsajy-python3-3.10.7/lib/python3.10/json/__init__.py", line 346, in loads
    return _default_decoder.decode(s)
  File "/nix/store/ay0kw1fy63pwa8n06wvm89d4p30jsajy-python3-3.10.7/lib/python3.10/json/decoder.py", line 337, in decode
    obj, end = self.raw_decode(s, idx=_w(s, 0).end())
  File "/nix/store/ay0kw1fy63pwa8n06wvm89d4p30jsajy-python3-3.10.7/lib/python3.10/json/decoder.py", line 355, in raw_decode
    raise JSONDecodeError("Expecting value", s, err.value) from None
json.decoder.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
```
and figured out that it _does_ work if you change directory to the nixpkgs root:
```
  0 at@dev:/home/at/code/system/nixpkgs/pkgs/tools/networking/curl-impersonate# ..
  0 at@dev:/home/at/code/system/nixpkgs/pkgs/tools/networking# ..
  0 at@dev:/home/at/code/system/nixpkgs/pkgs/tools# ..
  0 at@dev:/home/at/code/system/nixpkgs/pkgs# ..
  0 at@dev:/home/at/code/system/nixpkgs:prime# ./pkgs/tools/networking/curl-impersonate/update.py
stdout is: b'"/nix/store/bn0q0s3rb7n05xc47dj2i1v01mhibymg-source"\n'
stderr is: b"warning: Git tree '/home/at/code/system/nixpkgs' is dirty\n"
update-source-version: New version same as old version, nothing to do.
update.py: New vendorHash same as old vendorHash, nothing to do.
```
