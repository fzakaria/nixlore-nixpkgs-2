From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake.setupHook: define shareDocName
Date: Wed, 15 Jul 2020 07:38:11 +0000
Message-ID: <93166.c658601196@nixpkgs.nixlore.dev>
In-Reply-To: <93166@nixpkgs.nixlore.dev>
References: <93166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93166#issuecomment-658601196
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the parser using:

```bash
urls=(
    https://github.com/AndreasRoither/die-together/blob/5932e7562bcc94ce91ab848dba9ea0f3ce4153d2/DieTogether/CMakeLists.txt
    https://github.com/nhorro/libcsvevent/blob/0a016579e56eb09dc0c7454888d17adb00d056c9/CMakeLists.txt
    https://github.com/stream-labs/lib-streamlabs-datalane/blob/69edf8a083f74dd4a467d49e3b67a099399fb23b/CMakeLists.txt
    https://github.com/ojdkbuild/deps_curl/blob/6eb890ae3e86cc2ab91ea26dabbf5d2bb8d16ed7/resources/curl_7290_cmake/CMakeLists.txt
    https://github.com/JJscott/Gain2015/blob/ac48563ab755c85fb835397d5542ea9c46d89be6/work/CMakeLists.txt
    https://github.com/SolitaryThinker/C-YCSB/blob/814013c055081b7250a828c1a1e21b860fc65abc/CMakeLists.txt
    https://github.com/pyrech/telemetre/blob/9c03ff5e774a7ab42d4b04fbefc1303da0592750/projet_cmake/Plotter/CMakeLists.txt
    https://github.com/a1batross/xray-16-travis-playground/blob/84724ac518c53e1cb1138b332ce94a4daebc6c77/src/Layers/xrRenderPC_GL/CMakeLists.txt
    https://github.com/skypjack/eventpp/blob/42b905fa122a3ebe6ba5daae3d43be9fe195b194/CMakeLists.txt
    https://github.com/zakharov-binp/Scattering-study/blob/c46e4255e2d766287f9b4ee8b75aa7196d1464a3/Moliere_code/tbsw/source/TBTools/CMakeLists.txt
)
for url in "${urls[@]}"; do
    curl -s -L "${url//\/blob\///raw/}" | grep --only-matching --perl-regexp --ignore-case '\bproject\s*\(\s*"?\K([^[:space:]")]+)' | head -n1
done
```

The expected output

    UE4
    csvevent
    lib-datalane
    lookaside_curl
    CGRA_PROJECT_${CGRA_PROJECT}
    C-YCSB
    xrRender_GL
    event++
    TBTools
