From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages.vercel: it's not using the system Go for Go cloud functions on vercel dev
Date: Sat, 26 Mar 2022 17:11:01 +0000
Message-ID: <165857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165857
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am doing a project and running it locally using vercel dev.

This project uses a Golang cloud function on the API folder

Instead of using the system Go or reference it as a dependency it's using the provided go from `@vercel/go` so it triggers that problem when you run a binary that expects a FHS system but it's NixOS

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a simple project with an HTML file or something like this
2. Add at least one cloud function (using the `api` folder using go
3. `vercel dev`

### Expected behavior
vercel uses the system available Go, or the one declared as dependency

### Screenshots
```
[nix-shell:~/WORKSPACE/irrigationProject]$ vercel dev                                                                             [28/919]
Vercel CLI 24.0.0                                   
> Running Dev Command “react-scripts start”         
ℹ ｢wds｣: Project is running at http://192.168.1.10/ 
ℹ ｢wds｣: webpack output is served from              
ℹ ｢wds｣: Content not from webpack is served from /home/lucasew/WORKSPACE/irrigationProject/public
ℹ ｢wds｣: 404s will fallback to /                    
Starting the development server...                  
                                                    
> Ready! Available at http://localhost:3000         
Error! Command failed: go build -ldflags -s -w -o /nix/store/wqmssw3p3khlf4sp4g14m73kfmqpjdpk-vercel-24.0.0/lib/node_modules/vercel/node_m
odules/@vercel/go/dist/analyze /nix/store/wqmssw3p3khlf4sp4g14m73kfmqpjdpk-vercel-24.0.0/lib/node_modules/vercel/node_modules/@vercel/go/d
ist/analyze.go     
```
### Additional context
- Vercel 24.0.0
- NixOS
- nixpkgs: `github:NixOS/nixpkgs/73ad5f9e147c0d2a2061f1d4bd91e05078dc0b58` nixos-unstable

### Notify maintainers

@kidonng
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.14, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/nix/store/f71alr07xb2swc37fiqjr5h416qcs6wr-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165857
