From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FetchFromGitHub doesn't support branch names when using fetchgit
Date: Mon, 18 Jul 2022 10:48:06 +0000
Message-ID: <181935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181935
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```nix
{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/master";
  };

  outputs = { self, nixpkgs }: 
  let
    pkgs = nixpkgs.legacyPackages.x86_64-linux;
    go_boring_repo = pkgs.fetchFromGitHub {
      owner = "golang";
      repo = "go";
      rev = "dev.boringcrypto.go1.18";

      sha256 = "";
      #sha256 = "sha256-C3Bqe1JNBVbeanQUaQY09NDvK+/JQDQ/tNorr2jJXyg=";

      leaveDotGit = true;
    };
  in
  {

    packages.x86_64-linux.go_boring_repo = go_boring_repo;

    defaultPackage.x86_64-linux = go_boring_repo;

  };
}
```
results in output like
```
exporting https://github.com/golang/go.git (rev dev.boringcrypto.go1.18) into /nix/store/bqfq4db6nwycmkdrql9igsbrayqsw3g2-source
Initialized empty Git repository in /nix/store/bqfq4db6nwycmkdrql9igsbrayqsw3g2-source/.git/
fatal: couldn't find remote ref refs/tags/dev.boringcrypto.go1.18
remote: Enumerating objects: 12560, done.[K
remote: Counting objects:   0% (1/12560)[K
remote: Counting objects:   1% (126/12560)[K
remote: Counting objects:   2% (252/12560)[K
remote: Counting objects:   3% (377/12560)[K
remote: Counting objects:   4% (503/12560)[K
remote: Counting objects:   5% (628/12560)[K
remote: Counting objects:   6% (754/12560)[K
remote: Counting objects:   7% (880/12560)[K
remote: Counting objects:   8% (1005/12560)[K
remote: Counting objects:   9% (1131/12560)[K
remote: Counting objects:  10% (1256/12560)[K
remote: Counting objects:  11% (1382/12560)[K
remote: Counting objects:  12% (1508/12560)[K
remote: Counting objects:  13% (1633/12560)[K
remote: Counting objects:  14% (1759/12560)[K
remote: Counting objects:  15% (1884/12560)[K
remote: Counting objects:  16% (2010/12560)[K
remote: Counting objects:  17% (2136/12560)[K
remote: Counting objects:  18% (2261/12560)[K
remote: Counting objects:  19% (2387/12560)[K
remote: Counting objects:  20% (2512/12560)[K
remote: Counting objects:  21% (2638/12560)[K
remote: Counting objects:  22% (2764/12560)[K
remote: Counting objects:  23% (2889/12560)[K
remote: Counting objects:  24% (3015/12560)[K
remote: Counting objects:  25% (3140/12560)[K
remote: Counting objects:  26% (3266/12560)[K
remote: Counting objects:  27% (3392/12560)[K
remote: Counting objects:  28% (3517/12560)[K
remote: Counting objects:  29% (3643/12560)[K
remote: Counting objects:  30% (3768/12560)[K
remote: Counting objects:  31% (3894/12560)[K
remote: Counting objects:  32% (4020/12560)[K
remote: Counting objects:  33% (4145/12560)[K
remote: Counting objects:  34% (4271/12560)[K
remote: Counting objects:  35% (4396/12560)[K
remote: Counting objects:  36% (4522/12560)[K
remote: Counting objects:  37% (4648/12560)[K
remote: Counting objects:  38% (4773/12560)[K
remote: Counting objects:  39% (4899/12560)[K
remote: Counting objects:  40% (5024/12560)[K
remote: Counting objects:  41% (5150/12560)[K
remote: Counting objects:  42% (5276/12560)[K
remote: Counting objects:  43% (5401/12560)[K
remote: Counting objects:  44% (5527/12560)[K
remote: Counting objects:  45% (5652/12560)[K
remote: Counting objects:  46% (5778/12560)[K
remote: Counting objects:  47% (5904/12560)[K
remote: Counting objects:  48% (6029/12560)[K
remote: Counting objects:  49% (6155/12560)[K
remote: Counting objects:  50% (6280/12560)[K
remote: Counting objects:  51% (6406/12560)[K
remote: Counting objects:  52% (6532/12560)[K
remote: Counting objects:  53% (6657/12560)[K
remote: Counting objects:  54% (6783/12560)[K
remote: Counting objects:  55% (6908/12560)[K
remote: Counting objects:  56% (7034/12560)[K
remote: Counting objects:  57% (7160/12560)[K
remote: Counting objects:  58% (7285/12560)[K
remote: Counting objects:  59% (7411/12560)[K
remote: Counting objects:  60% (7536/12560)[K
remote: Counting objects:  61% (7662/12560)[K
remote: Counting objects:  62% (7788/12560)[K
remote: Counting objects:  63% (7913/12560)[K
remote: Counting objects:  64% (8039/12560)[K
remote: Counting objects:  65% (8164/12560)[K
remote: Counting objects:  66% (8290/12560)[K
remote: Counting objects:  67% (8416/12560)[K
remote: Counting objects:  68% (8541/12560)[K
remote: Counting objects:  69% (8667/12560)[K
remote: Counting objects:  70% (8792/12560)[K
remote: Counting objects:  71% (8918/12560)[K
remote: Counting objects:  72% (9044/12560)[K
remote: Counting objects:  73% (9169/12560)[K
remote: Counting objects:  74% (9295/12560)[K
remote: Counting objects:  75% (9420/12560)[K
remote: Counting objects:  76% (9546/12560)[K
remote: Counting objects:  77% (9672/12560)[K
remote: Counting objects:  78% (9797/12560)[K
remote: Counting objects:  79% (9923/12560)[K
remote: Counting objects:  80% (10048/12560)[K
remote: Counting objects:  81% (10174/12560)[K
remote: Counting objects:  82% (10300/12560)[K
remote: Counting objects:  83% (10425/12560)[K
remote: Counting objects:  84% (10551/12560)[K
remote: Counting objects:  85% (10676/12560)[K
remote: Counting objects:  86% (10802/12560)[K
remote: Counting objects:  87% (10928/12560)[K
remote: Counting objects:  88% (11053/12560)[K
remote: Counting objects:  89% (11179/12560)[K
remote: Counting objects:  90% (11304/12560)[K
remote: Counting objects:  91% (11430/12560)[K
remote: Counting objects:  92% (11556/12560)[K
remote: Counting objects:  93% (11681/12560)[K
remote: Counting objects:  94% (11807/12560)[K
remote: Counting objects:  95% (11932/12560)[K
remote: Counting objects:  96% (12058/12560)[K
remote: Counting objects:  97% (12184/12560)[K
remote: Counting objects:  98% (12309/12560)[K
remote: Counting objects:  99% (12435/12560)[K
remote: Counting objects: 100% (12560/12560)[K
remote: Counting objects: 100% (12560/12560), done.[K
remote: Compressing objects:   0% (1/10267)[K
remote: Compressing objects:   1% (103/10267)[K
remote: Compressing objects:   2% (206/10267)[K
remote: Compressing objects:   3% (309/10267)[K
remote: Compressing objects:   4% (411/10267)[K
remote: Compressing objects:   5% (514/10267)[K
remote: Compressing objects:   6% (617/10267)[K
remote: Compressing objects:   7% (719/10267)[K
remote: Compressing objects:   8% (822/10267)[K
remote: Compressing objects:   9% (925/10267)[K
remote: Compressing objects:  10% (1027/10267)[K
remote: Compressing objects:  11% (1130/10267)[K
remote: Compressing objects:  12% (1233/10267)[K
remote: Compressing objects:  13% (1335/10267)[K
remote: Compressing objects:  14% (1438/10267)[K
remote: Compressing objects:  15% (1541/10267)[K
remote: Compressing objects:  16% (1643/10267)[K
remote: Compressing objects:  17% (1746/10267)[K
remote: Compressing objects:  18% (1849/10267)[K
remote: Compressing objects:  19% (1951/10267)[K
remote: Compressing objects:  20% (2054/10267)[K
remote: Compressing objects:  21% (2157/10267)[K
remote: Compressing objects:  22% (2259/10267)[K
remote: Compressing objects:  23% (2362/10267)[K
remote: Compressing objects:  24% (2465/10267)[K
remote: Compressing objects:  25% (2567/10267)[K
remote: Compressing objects:  26% (2670/10267)[K
remote: Compressing objects:  27% (2773/10267)[K
remote: Compressing objects:  28% (2875/10267)[K
remote: Compressing objects:  29% (2978/10267)[K
remote: Compressing objects:  29% (3000/10267)[K
remote: Compressing objects:  30% (3081/10267)[K
remote: Compressing objects:  31% (3183/10267)[K
remote: Compressing objects:  32% (3286/10267)[K
remote: Compressing objects:  33% (3389/10267)[K
remote: Compressing objects:  34% (3491/10267)[K
remote: Compressing objects:  35% (3594/10267)[K
remote: Compressing objects:  36% (3697/10267)[K
remote: Compressing objects:  37% (3799/10267)[K
remote: Compressing objects:  38% (3902/10267)[K
remote: Compressing objects:  39% (4005/10267)[K
remote: Compressing objects:  40% (4107/10267)[K
remote: Compressing objects:  41% (4210/10267)[K
remote: Compressing objects:  42% (4313/10267)[K
remote: Compressing objects:  43% (4415/10267)[K
remote: Compressing objects:  44% (4518/10267)[K
remote: Compressing objects:  45% (4621/10267)[K
remote: Compressing objects:  46% (4723/10267)[K
remote: Compressing objects:  47% (4826/10267)[K
remote: Compressing objects:  48% (4929/10267)[K
remote: Compressing objects:  49% (5031/10267)[K
remote: Compressing objects:  50% (5134/10267)[K
remote: Compressing objects:  51% (5237/10267)[K
remote: Compressing objects:  52% (5339/10267)[K
remote: Compressing objects:  53% (5442/10267)[K
remote: Compressing objects:  54% (5545/10267)[K
remote: Compressing objects:  55% (5647/10267)[K
remote: Compressing objects:  56% (5750/10267)[K
remote: Compressing objects:  57% (5853/10267)[K
remote: Compressing objects:  58% (5955/10267)[K
remote: Compressing objects:  59% (6058/10267)[K
remote: Compressing objects:  60% (6161/10267)[K
remote: Compressing objects:  61% (6263/10267)[K
remote: Compressing objects:  62% (6366/10267)[K
remote: Compressing objects:  63% (6469/10267)[K
remote: Compressing objects:  64% (6571/10267)[K
remote: Compressing objects:  65% (6674/10267)[K
remote: Compressing objects:  66% (6777/10267)[K
remote: Compressing objects:  67% (6879/10267)[K
remote: Compressing objects:  68% (6982/10267)[K
remote: Compressing objects:  69% (7085/10267)[K
remote: Compressing objects:  70% (7187/10267)[K
remote: Compressing objects:  71% (7290/10267)[K
remote: Compressing objects:  72% (7393/10267)[K
remote: Compressing objects:  73% (7495/10267)[K
remote: Compressing objects:  74% (7598/10267)[K
remote: Compressing objects:  75% (7701/10267)[K
remote: Compressing objects:  76% (7803/10267)[K
remote: Compressing objects:  77% (7906/10267)[K
remote: Compressing objects:  78% (8009/10267)[K
remote: Compressing objects:  79% (8111/10267)[K
remote: Compressing objects:  80% (8214/10267)[K
remote: Compressing objects:  81% (8317/10267)[K
remote: Compressing objects:  82% (8419/10267)[K
remote: Compressing objects:  83% (8522/10267)[K
remote: Compressing objects:  84% (8625/10267)[K
remote: Compressing objects:  85% (8727/10267)[K
remote: Compressing objects:  86% (8830/10267)[K
remote: Compressing objects:  86% (8836/10267)[K
remote: Compressing objects:  87% (8933/10267)[K
remote: Compressing objects:  88% (9035/10267)[K
remote: Compressing objects:  89% (9138/10267)[K
remote: Compressing objects:  90% (9241/10267)[K
remote: Compressing objects:  91% (9343/10267)[K
remote: Compressing objects:  92% (9446/10267)[K
remote: Compressing objects:  93% (9549/10267)[K
remote: Compressing objects:  94% (9651/10267)[K
remote: Compressing objects:  95% (9754/10267)[K
remote: Compressing objects:  96% (9857/10267)[K
remote: Compressing objects:  97% (9959/10267)[K
remote: Compressing objects:  98% (10062/10267)[K
remote: Compressing objects:  99% (10165/10267)[K
remote: Compressing objects: 100% (10267/10267)[K
remote: Compressing objects: 100% (10267/10267), done.[K
Receiving objects:   0% (1/12560)
Receiving objects:   1% (126/12560)
Receiving objects:   2% (252/12560)
Receiving objects:   3% (377/12560)
Receiving objects:   4% (503/12560)
Receiving objects:   5% (628/12560)
Receiving objects:   6% (754/12560)
Receiving objects:   7% (880/12560)
Receiving objects:   8% (1005/12560)
Receiving objects:   9% (1131/12560)
Receiving objects:  10% (1256/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  11% (1382/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  12% (1508/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  13% (1633/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  14% (1759/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  15% (1884/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  16% (2010/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  17% (2136/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  18% (2261/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  19% (2387/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  20% (2512/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  21% (2638/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  22% (2764/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  23% (2889/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  24% (3015/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  25% (3140/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  26% (3266/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  27% (3392/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  28% (3517/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  29% (3643/12560), 2.97 MiB | 5.94 MiB/s
Receiving objects:  29% (3739/12560), 6.79 MiB | 6.67 MiB/s
Receiving objects:  30% (3768/12560), 6.79 MiB | 6.67 MiB/s
Receiving objects:  31% (3894/12560), 6.79 MiB | 6.67 MiB/s
Receiving objects:  32% (4020/12560), 6.79 MiB | 6.67 MiB/s
Receiving objects:  33% (4145/12560), 6.79 MiB | 6.67 MiB/s
Receiving objects:  34% (4271/12560), 6.79 MiB | 6.67 MiB/s
Receiving objects:  35% (4396/12560), 6.79 MiB | 6.67 MiB/s
Receiving objects:  36% (4522/12560), 6.79 MiB | 6.67 MiB/s
Receiving objects:  37% (4648/12560), 6.79 MiB | 6.67 MiB/s
Receiving objects:  38% (4773/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  39% (4899/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  40% (5024/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  41% (5150/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  42% (5276/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  43% (5401/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  44% (5527/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  45% (5652/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  46% (5778/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  47% (5904/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  48% (6029/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  49% (6155/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  50% (6280/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  51% (6406/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  51% (6492/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  52% (6532/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  53% (6657/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  54% (6783/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  55% (6908/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  56% (7034/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  57% (7160/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  58% (7285/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  59% (7411/12560), 10.10 MiB | 6.07 MiB/s
Receiving objects:  60% (7536/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  61% (7662/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  62% (7788/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  63% (7913/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  64% (8039/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  65% (8164/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  66% (8290/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  67% (8416/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  68% (8541/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  69% (8667/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  70% (8792/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  71% (8918/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  72% (9044/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  73% (9169/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  74% (9295/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  75% (9420/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  76% (9546/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  77% (9672/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  78% (9797/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  79% (9923/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  80% (10048/12560), 19.49 MiB | 9.01 MiB/s
Receiving objects:  81% (10174/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  82% (10300/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  83% (10425/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  84% (10551/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  85% (10676/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  86% (10802/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  87% (10928/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  88% (11053/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  89% (11179/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  90% (11304/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  91% (11430/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  92% (11556/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  93% (11681/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  94% (11807/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  95% (11932/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  96% (12058/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  97% (12184/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  98% (12309/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects:  99% (12435/12560), 25.82 MiB | 9.69 MiB/s
remote: Total 12560 (delta 2309), reused 6678 (delta 1806), pack-reused 0[K
Receiving objects: 100% (12560/12560), 25.82 MiB | 9.69 MiB/s
Receiving objects: 100% (12560/12560), 26.59 MiB | 9.81 MiB/s, done.
Resolving deltas:   0% (0/2309)
Resolving deltas:   1% (24/2309)
Resolving deltas:   2% (47/2309)
Resolving deltas:   3% (70/2309)
Resolving deltas:   4% (93/2309)
Resolving deltas:   5% (116/2309)
Resolving deltas:   6% (139/2309)
Resolving deltas:   7% (162/2309)
Resolving deltas:   8% (185/2309)
Resolving deltas:   9% (208/2309)
Resolving deltas:  10% (231/2309)
Resolving deltas:  11% (254/2309)
Resolving deltas:  12% (278/2309)
Resolving deltas:  13% (301/2309)
Resolving deltas:  14% (324/2309)
Resolving deltas:  15% (347/2309)
Resolving deltas:  16% (370/2309)
Resolving deltas:  17% (393/2309)
Resolving deltas:  18% (416/2309)
Resolving deltas:  19% (439/2309)
Resolving deltas:  20% (463/2309)
Resolving deltas:  21% (485/2309)
Resolving deltas:  22% (508/2309)
Resolving deltas:  23% (532/2309)
Resolving deltas:  24% (555/2309)
Resolving deltas:  25% (578/2309)
Resolving deltas:  26% (601/2309)
Resolving deltas:  27% (624/2309)
Resolving deltas:  28% (647/2309)
Resolving deltas:  29% (670/2309)
Resolving deltas:  30% (693/2309)
Resolving deltas:  31% (716/2309)
Resolving deltas:  32% (739/2309)
Resolving deltas:  33% (763/2309)
Resolving deltas:  34% (786/2309)
Resolving deltas:  35% (809/2309)
Resolving deltas:  36% (832/2309)
Resolving deltas:  37% (855/2309)
Resolving deltas:  38% (878/2309)
Resolving deltas:  39% (901/2309)
Resolving deltas:  40% (925/2309)
Resolving deltas:  41% (947/2309)
Resolving deltas:  42% (970/2309)
Resolving deltas:  43% (993/2309)
Resolving deltas:  44% (1016/2309)
Resolving deltas:  45% (1040/2309)
Resolving deltas:  46% (1063/2309)
Resolving deltas:  47% (1086/2309)
Resolving deltas:  48% (1110/2309)
Resolving deltas:  49% (1132/2309)
Resolving deltas:  50% (1155/2309)
Resolving deltas:  51% (1178/2309)
Resolving deltas:  52% (1201/2309)
Resolving deltas:  53% (1224/2309)
Resolving deltas:  54% (1247/2309)
Resolving deltas:  55% (1270/2309)
Resolving deltas:  56% (1294/2309)
Resolving deltas:  57% (1317/2309)
Resolving deltas:  58% (1340/2309)
Resolving deltas:  59% (1363/2309)
Resolving deltas:  60% (1386/2309)
Resolving deltas:  61% (1410/2309)
Resolving deltas:  62% (1433/2309)
Resolving deltas:  63% (1456/2309)
Resolving deltas:  64% (1478/2309)
Resolving deltas:  65% (1501/2309)
Resolving deltas:  66% (1524/2309)
Resolving deltas:  67% (1548/2309)
Resolving deltas:  68% (1571/2309)
Resolving deltas:  69% (1594/2309)
Resolving deltas:  70% (1617/2309)
Resolving deltas:  71% (1640/2309)
Resolving deltas:  72% (1663/2309)
Resolving deltas:  73% (1686/2309)
Resolving deltas:  74% (1709/2309)
Resolving deltas:  75% (1732/2309)
Resolving deltas:  76% (1755/2309)
Resolving deltas:  77% (1778/2309)
Resolving deltas:  78% (1802/2309)
Resolving deltas:  79% (1825/2309)
Resolving deltas:  80% (1848/2309)
Resolving deltas:  81% (1871/2309)
Resolving deltas:  82% (1894/2309)
Resolving deltas:  83% (1918/2309)
Resolving deltas:  84% (1940/2309)
Resolving deltas:  85% (1963/2309)
Resolving deltas:  86% (1986/2309)
Resolving deltas:  87% (2009/2309)
Resolving deltas:  88% (2032/2309)
Resolving deltas:  89% (2057/2309)
Resolving deltas:  90% (2079/2309)
Resolving deltas:  91% (2102/2309)
Resolving deltas:  92% (2126/2309)
Resolving deltas:  93% (2148/2309)
Resolving deltas:  94% (2171/2309)
Resolving deltas:  95% (2194/2309)
Resolving deltas:  96% (2217/2309)
Resolving deltas:  97% (2240/2309)
Resolving deltas:  98% (2263/2309)
Resolving deltas:  99% (2287/2309)
Resolving deltas: 100% (2309/2309)
Resolving deltas: 100% (2309/2309), done.
From https://github.com/golang/go
 * branch            HEAD       -> FETCH_HEAD
fatal: Not a valid object name 
Unrecognized git object type: 
Unable to checkout refs/tags/dev.boringcrypto.go1.18 from https://github.com/golang/go.git.
```

### Steps To Reproduce

1. `nix build .` using the above flake

### Expected behavior
It seems that this behavior is related to https://github.com/NixOS/nixpkgs/blob/07a2e6a4e31ea48408861607198972d60adaf4ad/pkgs/build-support/fetchgit/default.nix#L34-L40 . But, `fetchgit` _will work_ if provided both a `branchName` value and a `rev` value. I'm proposing a couple of improvements to `fetchFromGitHub` when `fetchgit` is used.

1. Abort immediately, maybe using an `assert` if `rev` is not a git hash indicating to a user that using branch names is not supported (I think this is wise even for tags, since tags can be forced to point to different commits). Currently, the clone succeeds except for the last step when an invalid branch name of `HEAD` is found. This is confusing since it appears that the git repo was found, the `rev` was valid the network operation to pull everything was successful, and that the `git` repo was healthy. The clone which will eventually fail also adds a bunch of time to the derivation unnecessarily.
or
1. Change `fetchFromGitHub` to pass down a new attribute, `branchName` in the event that the user wants to clone a specific commit from a specific branch to document which branch the desired commit belongs to, and fail in `nix-prefetch-git` if the commit is not in the requested branch.

### Additional context
I have only a weak understanding of the design and implementation of FODs and for these `build-support` helpers. So, my request/report may be way off-base.

Thanks for taking the time to read/consider it.

### Notify maintainers
@jonringer @sternenseemann @jtojnar @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181935
