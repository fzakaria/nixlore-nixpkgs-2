From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] arrow-cpp: 7.0.0 -> 8.0.0
Date: Sat, 07 May 2022 20:53:40 +0000
Message-ID: <171874.c1120288516@nixpkgs.nixlore.dev>
In-Reply-To: <171874@nixpkgs.nixlore.dev>
References: <171874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171874#issuecomment-1120288516
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also `python39Packages.apache-beam` failing on nixos x86_64 with:
```
__________ TestParquet.test_read_without_splitting_multiple_row_group __________

self = <apache_beam.io.parquetio_test.TestParquet testMethod=test_read_without_splitting_multiple_row_group>

    def test_read_without_splitting_multiple_row_group(self):
      file_name = self._write_data(count=12000, row_group_size=1000)
      # We expect 12000 elements, split into batches of 1000 elements. Create
      # a list of pa.Table instances to model this expecation
      expected_result = [
>         pa.Table.from_batches([batch]) for batch in self._records_as_arrow(
              count=12000).to_batches(chunksize=1000)
      ]

apache_beam/io/parquetio_test.py:370: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

>   ???
E   TypeError: to_batches() got an unexpected keyword argument 'chunksize'

pyarrow/table.pxi:3759: TypeError
```
