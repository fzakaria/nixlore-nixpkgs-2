From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug in Minio object storage server, devs of Minio suggest to upgrade
Date: Tue, 14 Jul 2020 00:19:30 +0000
Message-ID: <93086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93086
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
I really like using [Minio](https://min.io/) to share files. The current package of Minio worked well until I added permission policies.
There is a bug in the current version (2020-05-01T22-19-14Z) of the package. A detailed description of the bug is written in Minio's repo https://github.com/minio/minio/issues/10039.
Developers of Minio are confident that the bug is solved in newer versions.

I have tried to write an overlay with the last release
```
self: super: with super; {
  myminio = super.minio.overrideAttrs (oldAttrs: rec {
  # myminio = super.minio.override {
    version = "2020-07-02T00-15-09Z";
    src = super.fetchFromGitHub {
      owner = "minio";
      repo = "minio";
      rev = "RELEASE.2020-07-02T00-15-09Z";
      sha256 = "0vwqcrkqzfs34y26f0qsl5z0sndz7rhxxgi7dyk5izc9p2dq3d99";
    };
    buildFlagsArray = [''-ldflags=
      -s -w -X github.com/minio/minio/cmd.Version=2020-07-02T00-15-09Z
    ''];
  });
}
```
but I am stuck with this error while compiling
```
building
Building subPackage ./.
go: inconsistent vendoring in /build/source:
        github.com/go-sql-driver/mysql@v1.5.0: is explicitly required in go.mod, but vendor/modules.txt indicates github.com/go-sql-driver/mysql@v1.4.1

...

        gopkg.in/yaml.v2@v2.2.8: is explicitly required in go.mod, but vendor/modules.txt indicates gopkg.in/yaml.v2@v2.2.4

run 'go mod vendor' to sync, or use -mod=mod or -mod=readonly to ignore the vendor directory
```
I don't know the Go packaging enough to solve this by myself.
Can someone help me upgrade Minio ? I would like to help maintaining/packaging the apps that I use on nixpkgs but I am still a bit lost among all the nixpkgs attributes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93086
