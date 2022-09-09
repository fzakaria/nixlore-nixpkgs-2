From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysigma: 0.7.3 -> 0.8.1
Date: Fri, 09 Sep 2022 22:02:11 +0000
Message-ID: <190530.r1102959103@nixpkgs.nixlore.dev>
In-Reply-To: <190530@nixpkgs.nixlore.dev>
References: <190530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190530#pullrequestreview-1102959103
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

breaks all downstream packages:
```
or: builder for '/nix/store/89qhvs5d4y321a9ylxi8d43pimdw2azk-python3.10-pysigma-backend-insightidr-0.1.7.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/h217cishbysfzh1klydsz2c8y9y18xkg-python3.10-pysigma-backend-insightidr-0.1.7/lib/python3.10/site-packages/sigma/backends/insight_idr/insight_idr.py", line 12, in <module>
       >     class InsightIDRBackend(TextQueryBackend):
       >   File "/nix/store/h217cishbysfzh1klydsz2c8y9y18xkg-python3.10-pysigma-backend-insightidr-0.1.7/lib/python3.10/site-packages/sigma/backends/insight_idr/insight_idr.py", line 14, in InsightIDRBackend
       >     backend_processing_pipeline : ClassVar[ProcessingPipeline] = insight_idr_pipeline()
       >   File "/nix/store/h217cishbysfzh1klydsz2c8y9y18xkg-python3.10-pysigma-backend-insightidr-0.1.7/lib/python3.10/site-packages/sigma/pipelines/insight_idr/insight_idr.py", line 65, in insight_idr_pipeline
       >     ProcessingItem(
       >   File "<string>", line 14, in __init__
       >   File "/nix/store/rydimp78bhir9qvi66bhzmnkxw0ala7c-python3.10-pysigma-0.8.1/lib/python3.10/site-packages/sigma/processing/pipeline.py", line 125, in __post_init__
       >     raise SigmaTypeError(f"Detection item processing condition '{str(detection_item_condition)}' is not a DetectionItemProcessingCondition")
       > sigma.exceptions.SigmaTypeError: Detection item processing condition 'IncludeFieldCondition(fields=['CurrentDirectory', 'IntegrityLevel', 'imphash', 'Imphash', 'LogonId'], type='plain')' is not a DetectionItemProcessingCondition
       For full logs, run 'nix log /nix/store/89qhvs5d4y321a9ylxi8d43pimdw2azk-python3.10-pysigma-backend-insightidr-0.1.7.drv'.
```
