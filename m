From: "sakib00" <sakib00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Mon, 24 Jul 2023 10:33:22 +0000
Message-ID: <240509.c1647651974@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1647651974
X-GitHub-Login: sakib00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @ksilp, thank you for your comments I was able to run the program. However, it is failing due to this. 

![image](https://github.com/NixOS/nixpkgs/assets/34135349/a567bb4c-a7f7-41fd-9101-8e6fe0439599)
![image](https://github.com/NixOS/nixpkgs/assets/34135349/594d12c3-c56c-4820-a0df-9e06b3aa6369)

Do you know how to solve this? 

This is my config.yaml

```
namespace: OWASP
output:
  file_path: ./Fluid-Attacks-Results.csv
  format: CSV
working_dir: .
sast:
  include:
    - .
# sca:
#   include:
#     - .
# Note: uncomment this if you want to analyze .apk files.
# apk:
# include:
#- /app/app-arm-debug-Android5.apk
#- /app/app-arm-debug.apk
checks:
  - F001
  - F004
  - F008
  - F009
  - F010
  - F011
  - F012
  - F015
  - F016
  - F017
  - F020
  - F021
  - F022
  - F023
  - F031
  - F034
  - F035
  - F037
  - F042
  - F043
  - F052
  - F055
  - F056
  - F058
  - F073
  - F075
  - F079
  - F080
  - F082
  - F085
  - F086
  - F089
  - F091
  - F092
  - F094
  - F096
  - F098
  - F099
  - F100
  - F103
  - F107
  - F112
  - F120
  - F127
  - F128
  - F129
  - F130
  - F131
  - F132
  - F133
  - F134
  - F143
  - F160
  - F176
  - F177
  - F182
  - F200
  - F203
  - F206
  - F207
  - F211
  - F234
  - F239
  - F246
  - F247
  - F250
  - F252
  - F256
  - F257
  - F258
  - F259
  - F266
  - F267
  - F268
  - F277
  - F281
  - F300
  - F313
  - F320
  - F325
  - F333
  - F335
  - F338
  - F346
  - F363
  - F372
  - F380
  - F381
  - F393
  - F394
  - F396
  - F398
  - F400
  - F401
  - F402
  - F406
  - F407
  - F408
  - F409
  - F411
  - F412
  - F413
  - F414
  - F416
  - F418
language: EN

```

And this is my folder structure: 
Repo
ㄴ  config.yaml

Command I used:
`docker run -v /Repo ghcr.io/fluidattacks/makes/amd64 m gitlab:fluidattacks/universe@trunk OUTPUT ./result.csv /skims scan ./config.yaml`
