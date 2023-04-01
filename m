From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Sat, 01 Apr 2023 12:56:56 +0000
Message-ID: <223827.c1492962479@nixpkgs.nixlore.dev>
In-Reply-To: <223827@nixpkgs.nixlore.dev>
References: <223827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223827#issuecomment-1492962479
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Apparently the hls release has only happened partially, yet.

https://github.com/haskell/haskell-language-server/issues/3546

I suggest waiting until it is finished. When jailbreaking everything I currently encounter a build error in hls-test-utils:
```
hls-test-utils> [2 of 2] Compiling Test.Hls         ( src/Test/Hls.hs, dist/build/Test/Hls.o, dist/build/Test/Hls.dyn_o )
hls-test-utils> 
hls-test-utils> src/Test/Hls.hs:243:32: error:
hls-test-utils>     • Couldn't match type: Recorder (WithPriority (Doc a0))
hls-test-utils>                      with: IO (Recorder (WithPriority (Doc ann)))
hls-test-utils>       Expected: Priority -> IO (Recorder (WithPriority (Doc ann)))
hls-test-utils>         Actual: Priority -> Recorder (WithPriority (Doc a0))
hls-test-utils>     • In the result of a function call
hls-test-utils>       In a stmt of a 'do' block:
hls-test-utils>         docWithPriorityRecorder <- makeDefaultStderrRecorder Nothing Debug
hls-test-utils>       In the expression:
hls-test-utils>         do docWithPriorityRecorder <- makeDefaultStderrRecorder
hls-test-utils>                                         Nothing Debug
hls-test-utils>            definedEnvVars <- forM
hls-test-utils>                                envVars (\ var -> fromMaybe "0" <$> lookupEnv var)
hls-test-utils>            let logStdErr = any (...) definedEnvVars
hls-test-utils>                docWithFilteredPriorityRecorder = ...
hls-test-utils>                ....
hls-test-utils>            pure (cmapWithPrio pretty docWithFilteredPriorityRecorder, logger_)
hls-test-utils>     • Relevant bindings include
hls-test-utils>         initialiseTestRecorder :: [String]
hls-test-utils>                                   -> IO (Recorder (WithPriority a), WithPriority (Doc ann) -> IO ())
hls-test-utils>           (bound at src/Test/Hls.hs:242:1)
hls-test-utils>     |
hls-test-utils> 243 |     docWithPriorityRecorder <- makeDefaultStderrRecorder Nothing Debug
hls-test-utils>     |                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
error: builder for '/nix/store/aq6mv0prmidfg4z7dgnp5kpckv2kw4f8-hls-test-utils-1.5.0.0.drv' failed with exit code 1;
```
which confuses me, because I can’t find any changes related to that function in the last year. But for the off chance that the complete release will actually fix this, I will hold my feet still for now.
