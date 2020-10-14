From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.umap-learn: 0.3.10 -> 0.4.5
Date: Wed, 14 Oct 2020 11:24:06 +0000
Message-ID: <100487.c708339071@nixpkgs.nixlore.dev>
In-Reply-To: <100487@nixpkgs.nixlore.dev>
References: <100487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100487#issuecomment-708339071
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The third test seems to be flaky since it passes sometimes. Here is the error:
```
____________________________ test_sparse_hellinger _____________________________

sparse_spatial_data = <12x20 sparse matrix of type '<class 'numpy.float64'>'
        with 63 stored elements in Compressed Sparse Row format>

    def test_sparse_hellinger(sparse_spatial_data):
        dist_matrix = dist.pairwise_special_metric(
            np.abs(sparse_spatial_data[:-2].toarray())
        )
        test_matrix = np.array(
            [
                [
                    spdist.sparse_hellinger(
                        np.abs(sparse_spatial_data[i]).indices,
                        np.abs(sparse_spatial_data[i]).data,
                        np.abs(sparse_spatial_data[j]).indices,
                        np.abs(sparse_spatial_data[j]).data,
                    )
                    for j in range(sparse_spatial_data.shape[0] - 2)
                ]
                for i in range(sparse_spatial_data.shape[0] - 2)
            ]
        )

>       assert_array_almost_equal(
            test_matrix,
            dist_matrix,
            err_msg="Sparse distances don't match " "for metric hellinger",
            decimal=4,
        )
E       AssertionError: 
E       Arrays are not almost equal to 4 decimals
E       Sparse distances don't match for metric hellinger
E       Mismatched elements: 1 / 100 (1%)
E       Max absolute difference: 0.00015389
E       Max relative difference: 1.94364094e-08
E        x: array([[4.4424e-05, 1.0000e+00, 8.4342e-01, 9.5723e-01, 8.5692e-01,
E               8.9906e-01, 1.0000e+00, 5.1850e-01, 8.3013e-01, 8.2275e-01],
E              [1.0000e+00, 1.0601e-04, 8.8778e-01, 7.1078e-01, 8.8114e-01,...
E        y: array([[0.    , 1.    , 0.8434, 0.9572, 0.8569, 0.8991, 1.    , 0.5185,
E               0.8301, 0.8228],
E              [1.    , 0.    , 0.8878, 0.7108, 0.8811, 0.8246, 0.6627, 0.9032,...

umap/tests/test_umap_metrics.py:436: AssertionError
```
