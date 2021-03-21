From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.simplekml: update meta; python3Packages.influxdb: enable tests
Date: Sun, 21 Mar 2021 15:27:56 +0000
Message-ID: <114545.c803603826@nixpkgs.nixlore.dev>
In-Reply-To: <114545@nixpkgs.nixlore.dev>
References: <114545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114545#issuecomment-803603826
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
b925c12ec4e0b8326bc41268d30d0c0dc2029735 is the first bad commit
commit b925c12ec4e0b8326bc41268d30d0c0dc2029735
Merge: fc345a51dd8 b4e58d9832c
Author: Fabian Affolter <fabian@affolter-engineering.ch>
Date:   Sun Mar 21 10:05:49 2021 +0100

    Merge pull request #114545 from fabaff/meta-simplekml
    
    python3Packages.simplekml: update meta; python3Packages.influxdb: enable tests

 .../python-modules/influxdb/default.nix            | 48 +++++++++++++++++-----
 .../python-modules/simplekml/default.nix           | 13 ++++--
 2 files changed, 46 insertions(+), 15 deletions(-)
```
This broke the influxdb package due to a not working test:
```
______ TestDataFrameClient.test_write_points_from_dataframe_with_nan_json ______

self = <influxdb.tests.dataframe_client_test.TestDataFrameClient testMethod=test_write_points_from_dataframe_with_nan_json>

    def test_write_points_from_dataframe_with_nan_json(self):
        """Test write points from json with NaN lines."""
        now = pd.Timestamp('1970-01-01 00:00+00:00')
        dataframe = pd.DataFrame(data=[["1", 1, np.inf], ["2", 2, np.nan]],
                                 index=[now, now + timedelta(hours=1)],
                                 columns=["column_one", "column_two",
                                          "column_three"])
        expected = (
            b"foo column_one=\"1\",column_two=1i 0\n"
            b"foo column_one=\"2\",column_two=2i "
            b"3600000000000\n"
        )

        with requests_mock.Mocker() as m:
            m.register_uri(requests_mock.POST,
                           "http://localhost:8086/write",
                           status_code=204)

            cli = DataFrameClient(database='db')

            cli.write_points(dataframe, 'foo', protocol='json')
>           self.assertEqual(m.last_request.body, expected)
E           AssertionError: b'foo column_one=1.0,column_two=1.0 0\nfoo column_one="2",[25 chars]00\n' != b'foo column_one="1",column_two=1i 0\nfoo column_one="2",c[24 chars]00\n'

influxdb/tests/dataframe_client_test.py:1175: AssertionError
```
