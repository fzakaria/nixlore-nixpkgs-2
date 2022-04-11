From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jl: build failure due to ghc 9
Date: Mon, 11 Apr 2022 12:32:44 +0000
Message-ID: <168256.c1094993426@nixpkgs.nixlore.dev>
In-Reply-To: <168256@nixpkgs.nixlore.dev>
References: <168256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168256#issuecomment-1094993426
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reporting this issue; I can reproduce it. The problem is not in the warning displayed in the last 10 log lines, but in an earlier error:

```
[4 of 9] Compiling JL.Serializer    ( src/JL/Serializer.hs, dist/build/JL/Serializer.o, dist/build/JL/Se
rializer.dyn_o )

src/JL/Serializer.hs:39:30: error:
    • Couldn't match type ‘Data.HashMap.Internal.HashMap Text’
                     with ‘Data.Aeson.KeyMap.KeyMap’
      Expected: Object
        Actual: Data.HashMap.Internal.HashMap Text Value
    • In the first argument of ‘Object’, namely ‘(fmap coreToValue hm)’
      In the expression: Object (fmap coreToValue hm)
      In a case alternative:
          RecordCore hm -> Object (fmap coreToValue hm)
   |     
39 |     RecordCore hm -> Object (fmap coreToValue hm)
   |                              ^^^^^^^^^^^^^^^^^^^
```

Unfortunately I don't think that I will be able to contribute further to this issue.
