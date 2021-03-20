From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpd 0.22.6 doesn't build in Darwin
Date: Sat, 20 Mar 2021 21:17:15 +0000
Message-ID: <117061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117061
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
mpd 0.22.6 doesn't build in Darwin, because it requires C++17.

**To Reproduce**
Log from latest Hydra job:

https://hydra.nixos.org/build/139209751/nixlog/1

Relevant lines:
```
../src/ls.cxx:46:14: error: no member named 'merge' in 'std::__1::set<std::__1::basic_string<char>, std::__1::less<std::__1::basic_string<char> >, std::__1::allocator<std::__1::basic_string<char> > >'
                        protocols.merge(plugin.protocols());
                        ~~~~~~~~~ ^
../src/ls.cxx:44:29: warning: lambda capture 'protocols' is not required to be captured for this use [-Wunused-lambda-capture]
        decoder_plugins_for_each([&protocols](const auto &plugin){
                                  ~^~~~~~~~~
../src/ls.cxx:66:14: error: no member named 'merge' in 'std::__1::set<std::__1::basic_string<char>, std::__1::less<std::__1::basic_string<char> >, std::__1::allocator<std::__1::basic_string<char> > >'
                        protocols.merge(plugin.protocols());
                        ~~~~~~~~~ ^
../src/ls.cxx:64:37: warning: lambda capture 'protocols' is not required to be captured for this use [-Wunused-lambda-capture]
        decoder_plugins_for_each_enabled([&protocols](const auto &plugin){
                                          ~^~~~~~~~~
2 warnings and 2 errors generated.
```
**Additional context**
The error is related to `std::set::merge` not found. It was added in C++17.

**Notify maintainers**

@tobim @fpletz

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [mpd, mpd-small]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117061
