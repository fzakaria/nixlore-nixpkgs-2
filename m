From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goodhosts: init at v1.1.1
Date: Sun, 08 Oct 2023 03:21:20 +0000
Message-ID: <256548.r1663149660@nixpkgs.nixlore.dev>
In-Reply-To: <256548@nixpkgs.nixlore.dev>
References: <256548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256548#pullrequestreview-1663149660
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build for me:
```
❯ nix log /nix/store/y0988yjvgr9hnzcfcrlaicpp4329am29-goodhosts-1.1.1.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/y0988yjvgr9hnzcfcrlaicpp4329am29-goodhosts-1.1.1.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/n5dp7i56fr32frw42kwffpvc6snyhiif-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage .
go: inconsistent vendoring in /build/source:
        github.com/goodhosts/hostsfile@v0.1.2: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/olekukonko/tablewriter@v0.0.4: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/sirupsen/logrus@v1.4.2: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/t-tomalak/logrus-easy-formatter@v0.0.0-20190827215021-c074f06c5816: is explicitly required in go.mod, but not marked as explicit in vend>
        github.com/urfave/cli/v2@v2.1.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/asaskevich/govalidator@v0.0.0-20210307081110-f21760c49a8d: is explicitly required in go.mod, but not marked as explicit in vendor/module>
        github.com/cpuguy83/go-md2man/v2@v2.0.0-20190314233015-f79a8a8ca69d: is explicitly required in go.mod, but not marked as explicit in vendor/modules>
        github.com/dimchansky/utfbom@v1.1.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/konsorten/go-windows-terminal-sequences@v1.0.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/mattn/go-runewidth@v0.0.7: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/russross/blackfriday/v2@v2.0.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/shurcooL/sanitized_anchor_name@v1.0.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/sys@v0.0.0-20190422165155-953cdadca894: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt

        To ignore the vendor directory, use -mod=readonly or -mod=mod.
        To sync the vendor directory, run:
                go mod vendor
```
