From: "xpe" <xpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neo4j error: compgen not found
Date: Tue, 13 Jul 2021 16:07:11 +0000
Message-ID: <130112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130112
X-GitHub-Login: xpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`neo4j` gives an error saying that `compgen` is not found.

**To Reproduce**

`neo4j version` (with a slight change to set JAVA_HOME correctly, see #130106) gives:
```
/nix/store/lrsrks8z0snvvbxqcb6avsvrqg001w01-neo4j-3.5.14/share/neo4j/bin/neo4j: line 308: compgen: command not found
neo4j 3.5.14
```
**Expected behavior**

The error should not occur.

**Screenshots**

Here is the relevant code triggering the error:
```nix
setup_arbiter_options() {
  is_arbiter() {
    compgen -G "${NEO4J_LIB}/neo4j-server-enterprise-*.jar" >/dev/null && \
      [[ "$(echo "${dbms_mode:-}" | tr [:lower:] [:upper:])" == "ARBITER" ]]
  }
  # ...
  # ...
```
**Additional context**

Via [this IRC log](https://logs.nix.samueldr.com/nixos/2018-01-16):
```
10:01 <srhb> Hurr. Any psychic debuggers on the line? I'm trying to use optparse-applicatives bash completion with a shell hook, but I get "bash: compgen: command not found" when I use the action completer 
10:02 <srhb> I'm probably missing something obvious. 
10:07 <tilpner> srhb - Make sure to use bashInteractive, not bash 
10:08 <tilpner> Or bashCompletion/bash-completion maybe 
10:10 <srhb> tilpner: Isn't bashInteractive the default for nix-shell? 
10:10 <tilpner> srhb - I don't know 
10:10 <srhb> Hum... Not sure how to switch it anyway. 
10:11 <tilpner> But nis -p bash --run 'bash -c compgen' errors while nis -p bashInteractive --run 'bash -c compgen doesn't output anything 
10:11 <tilpner> I don't actually use bash, so I'm clueless too 
10:11 <srhb> tilpner: Got it. Thank you. 
```
Along these lines, another nix package (ccache) uses the following code to solve the problem, seems to me:
```nix
doCheck = true;
  checkInputs = [
    # test/run requires the compgen function which is available in
    # bashInteractive, but not bash.
    bashInteractive
  ] ++ lib.optional stdenv.isDarwin xcodebuild;
```
Source(s):
* [NixOS/nixpkgs/.../ccache/default.nix commit:3b6c3bee][1]
* [NixOS/nixpkgs/.../ccache/default.nix branch:master][2]

[1]: https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/tools/misc/ccache/default.nix#L48
[2]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/ccache/default.nix

**Public Mentions**

Also [mentioned on Reddit about two years ago](https://www.reddit.com/r/NixOS/comments/avtnz5/nix_package_manager_makes_me_feel_dumb/ehi6927):

> The neo4j start script complains about not being able to find compgen. I’m not sure how important compgen is to the startup process, but I did some research and it’s part of the ImageMagick package. I installed ImageMagick and now have compgen, but the neoj4 start script still does not find it... This feels hopeless. I’ll just use the commercial desktop version.

... though I don't think a bug report was filed at that time (?).

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(xpe): `"nixpkgs-21.11pre294471.51bb9f3e9ab"`
 - nixpkgs: `/Users/xpe/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: neo4j
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130112
