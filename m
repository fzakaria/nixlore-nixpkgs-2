From: "kagworld" <kagworld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn sets $NODE env variable to the node version from nix which breaks some usages
Date: Fri, 24 Mar 2023 03:36:26 +0000
Message-ID: <145634.c1482202982@nixpkgs.nixlore.dev>
In-Reply-To: <145634@nixpkgs.nixlore.dev>
References: <145634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145634#issuecomment-1482202982
X-GitHub-Login: kagworld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be using the wrong version
```
$ yarn node -v
yarn node v1.22.18
v14.20.1
...

```
workaround
```
$ node `which yarn` node -v
yarn node v1.22.18
v18.9.1
```

nodePackages.yarn pinned the nodejs version that got installed the first time
```
$ head -1 `which yarn`
#!/nix/store/4fxksc2amz0s8cb0hxnwrcnrc17zdm70-nodejs-14.20.1/bin/node
```
